import Foundation
import Observation

struct RampForecast: Decodable {
    struct Window: Decodable, Identifiable {
        let task: RampTask
        let opensAt: Int
        var id: RampTask { task }
    }

    let schema: Int
    let id: String
    let flight: String
    let gate: String
    let plannedMinutes: Int
    let serviceMinutes: Int
    let reserveMinutes: Int
    let bookedWindows: [Window]

    init(plan: RampPlan) {
        schema = 1
        id = plan.id
        flight = plan.flight
        gate = plan.gate
        plannedMinutes = plan.target
        serviceMinutes = plan.serviceMinutes
        reserveMinutes = plan.target - plan.serviceMinutes
        bookedWindows = plan.operations.filter { $0.opensAt > 0 }
            .map { Window(task: $0.task, opensAt: $0.opensAt) }
    }
}

enum RampForecastWire {
    static let defaultOrigin = "https://airport.airportgroundcrew.com/"

    private static let session: URLSession = {
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = 8
        config.timeoutIntervalForResource = 10
        config.httpShouldSetCookies = false
        config.httpCookieStorage = nil
        config.urlCredentialStorage = nil
        config.urlCache = URLCache(memoryCapacity: 512 * 1024, diskCapacity: 0)
        return URLSession(configuration: config)
    }()

    static func origin(from text: String) -> URL? {
        let input = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard var parts = URLComponents(string: input),
              parts.scheme?.lowercased() == "https",
              let host = parts.host, !host.isEmpty,
              parts.user == nil, parts.password == nil, parts.query == nil,
              parts.fragment == nil, parts.path.isEmpty || parts.path == "/" else { return nil }
        parts.path = "/"
        return parts.url
    }

    static func fetch(_ plan: RampPlan, origin: URL, refresh: Bool = false) async throws -> RampForecast {
        let url = origin.appending(path: "api/v1/shifts/\(plan.id).json")
        var request = URLRequest(url: url)
        if refresh { request.cachePolicy = .reloadIgnoringLocalCacheData }
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        let (bytes, response) = try await session.bytes(for: request)
        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200, http.url?.scheme == "https",
              http.url?.host == origin.host,
              http.mimeType == "application/json" else { throw ForecastError.reply }

        var data = Data()
        for try await byte in bytes {
            guard data.count < 8192 else { throw ForecastError.reply }
            data.append(byte)
        }
        let forecast = try JSONDecoder().decode(RampForecast.self, from: data)
        guard forecast.schema == 1, forecast.id == plan.id,
              forecast.flight == plan.flight, forecast.gate == plan.gate,
              (1...240).contains(forecast.serviceMinutes),
              (1...240).contains(forecast.plannedMinutes),
              forecast.reserveMinutes == forecast.plannedMinutes - forecast.serviceMinutes,
              Set(forecast.bookedWindows.map(\.task)).count == forecast.bookedWindows.count,
              forecast.bookedWindows.allSatisfy({ (1...240).contains($0.opensAt) }) else {
            throw ForecastError.reply
        }
        return forecast
    }

    enum ForecastError: Error { case reply }
}

@MainActor
@Observable
final class RampForecastModel {
    private(set) var hosted: RampForecast?
    private(set) var requesting = false
    private(set) var status: String?
    @ObservationIgnored private var currentRequest = UUID()

    func load(_ plan: RampPlan, origin: String, refresh: Bool = false) async {
        let requestID = UUID()
        currentRequest = requestID
        hosted = nil
        status = nil
        guard let url = RampForecastWire.origin(from: origin) else {
            requesting = false
            return
        }

        requesting = true
        defer {
            if currentRequest == requestID { requesting = false }
        }
        do {
            let result = try await RampForecastWire.fetch(plan, origin: url, refresh: refresh)
            guard currentRequest == requestID, !Task.isCancelled else { return }
            hosted = result
            status = url.host
        } catch {
            guard currentRequest == requestID, !Task.isCancelled else { return }
            status = "The service is unavailable. Showing the forecast saved on this iPhone."
        }
    }
}
