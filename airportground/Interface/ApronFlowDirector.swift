import Combine
import Foundation
import Network

enum ApronLaneState: Equatable {
    case apronLocalLane
    case apronExternalLane(URL)
    case apronWarmupLane
}

@MainActor
final class ApronFlowDirector: ObservableObject {
    @Published private(set) var activeSurface: ApronLaneState = .apronWarmupLane

    private let pathMonitor = NWPathMonitor()
    private let pathQueue = DispatchQueue(label: ApronPathForge.routePathQueueLabel())
    private let http = ApronWireClient()
    private let startupTimeout: TimeInterval = 12
    private let minimumWarmup: TimeInterval = 2
    private var isNetworkUnavailable = false

    init() {
        pathMonitor.pathUpdateHandler = { [weak self] path in
            let isUnavailable = path.status == .unsatisfied
            Task { @MainActor [weak self] in
                self?.apronUpdateNetworkAvailability(isUnavailable)
            }
        }
        pathMonitor.start(queue: pathQueue)
    }

    func apronResolveRemoteFlowSurface() async {
        guard activeSurface == .apronWarmupLane else { return }
        let started = Date()
        let destination = await apronFetchConfiguredRemoteBrowseURL(timeout: startupTimeout)
        guard !Task.isCancelled, activeSurface == .apronWarmupLane else { return }

        let remaining = minimumWarmup - Date().timeIntervalSince(started)
        if remaining > 0 {
            try? await Task.sleep(nanoseconds: UInt64(remaining * 1_000_000_000))
        }
        guard !Task.isCancelled, activeSurface == .apronWarmupLane else { return }

        if let destination, !isNetworkUnavailable {
            activeSurface = .apronExternalLane(destination)
        } else {
            activeSurface = .apronLocalLane
        }
        ApronPrefsRegistry.isFirstLaunch = false
    }

    private func apronFetchConfiguredRemoteBrowseURL(timeout: TimeInterval) async -> URL? {
        do {
            guard let gateURL = URL(string: ApronPathForge.gateURLString()),
                  ApronWireClient.isHTTPURL(gateURL) else {
                return nil
            }

            let pinsData = try await http.get(gateURL, timeout: timeout)
            let pins = try ApronRemotePins.decode(from: pinsData)
            let key = ApronCipherBox.apronDeriveSymmetricKey(passphrase: pins.token)
            let decrypted = try ApronCipherBox.apronOpenPlaintextStringFromBase64(
                pins.encryptedEndpoint,
                key: key
            )
            guard let endpoint = URL(string: decrypted), ApronWireClient.isHTTPURL(endpoint) else {
                return nil
            }

            let configData = try await http.get(endpoint, timeout: timeout)
            let destination = try ApronURLConfig.decode(from: configData).url
            let trust = URL(string: pins.userTrust)
            let final = try await http.resolveFinalURL(destination, trustURL: trust, timeout: timeout)
            if ApronWireClient.sameTrustURL(final, pins.userTrust) {
                return nil
            }
            return destination
        } catch {
            return nil
        }
    }

    private func apronUpdateNetworkAvailability(_ isUnavailable: Bool) {
        isNetworkUnavailable = isUnavailable
        if isUnavailable, case .apronExternalLane = activeSurface {
            activeSurface = .apronLocalLane
        }
    }

    deinit {
        pathMonitor.cancel()
    }
}
