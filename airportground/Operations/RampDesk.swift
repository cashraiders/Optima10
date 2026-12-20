import Foundation
import Observation

@Observable
final class RampDesk {
    private struct Ledger: Codable {
        var rotation: RampRotation?
        var qualifications: Set<String> = []
        var didFinishTour = false
        var hapticsEnabled = true
        var prefersHints = true
        var forecastOrigin = ""
        var forecastsDisabled: Bool?

        private enum CodingKeys: String, CodingKey {
            case rotation, qualifications, didFinishTour, prefersHints, forecastOrigin, forecastsDisabled
            case hapticsEnabled = "soundFeedback"
        }
    }

    private static let ledgerKey = "ramp.relay.ledger.v1"
    private struct LegacyReports: Decodable {
        let reports: [RampReport]
    }

    private let defaults: UserDefaults
    private var ledger: Ledger
    @ObservationIgnored private var encodedReports: Data
    private(set) var reports: [RampReport]

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let decoder = JSONDecoder()
        let snapshot = defaults.dictionary(forKey: Self.ledgerKey)
        let legacy = defaults.data(forKey: Self.ledgerKey)
        let ledgerData = snapshot?["desk"] as? Data ?? legacy
        ledger = ledgerData.flatMap { try? decoder.decode(Ledger.self, from: $0) } ?? Ledger()
        let archive = snapshot?["reports"] as? Data
        let storedReports = archive.flatMap { try? decoder.decode([RampReport].self, from: $0) }
            ?? legacy.flatMap { try? decoder.decode(LegacyReports.self, from: $0).reports }
            ?? []
        reports = storedReports
        encodedReports = archive ?? (try? JSONEncoder().encode(storedReports)) ?? Data("[]".utf8)
    }

    var didFinishTour: Bool { ledger.didFinishTour }
    var qualifications: Set<String> { ledger.qualifications }
    var rotation: RampRotation? { ledger.rotation }
    var activePlan: RampPlan? { rotation.flatMap { RampLibrary.plan($0.planID) } }
    var suggestedPlan: RampPlan {
        guard let last = reports.first?.plan else { return RampLibrary.initial }
        return RampLibrary.next(after: last, fulfilled: qualifications)
    }
    var plan: RampPlan { activePlan ?? suggestedPlan }
    var registrationCount: Int { RampLibrary.plans.count { isUnlocked($0) } }

    var hapticsEnabled: Bool {
        get { ledger.hapticsEnabled }
        set {
            ledger.hapticsEnabled = newValue
            saveLedger()
        }
    }

    var prefersHints: Bool {
        get { ledger.prefersHints }
        set {
            ledger.prefersHints = newValue
            saveLedger()
        }
    }

    var forecastOrigin: String {
        get {
            if ledger.forecastsDisabled == true { return "" }
            return ledger.forecastOrigin.isEmpty ? RampForecastWire.defaultOrigin : ledger.forecastOrigin
        }
        set {
            ledger.forecastOrigin = newValue
            ledger.forecastsDisabled = newValue.isEmpty
            saveLedger()
        }
    }

    var suggestedOperation: RampOperation? {
        guard let rotation else { return nil }
        return plan.operations.filter { readiness($0, in: rotation.completed) == .ready }
            .min { rotation.hold(for: $0) < rotation.hold(for: $1) }
    }

    var operationQueue: [RampOperation] {
        guard let rotation else { return [] }
        let done = rotation.completed
        let pending = plan.operations.filter { !done.contains($0.task) }
        return pending.filter { readiness($0, in: done) == .ready }
            + pending.filter { readiness($0, in: done) == .waiting }
            + plan.operations.filter { done.contains($0.task) }
    }

    func finishTour() {
        ledger.didFinishTour = true
        saveLedger()
    }

    func isUnlocked(_ plan: RampPlan) -> Bool { qualifications.count >= plan.unlockAfter }

    func rolesRemaining(_ plan: RampPlan) -> Int { max(0, plan.unlockAfter - qualifications.count) }

    func readiness(_ operation: RampOperation) -> RampReadiness {
        readiness(operation, in: rotation?.completed ?? [])
    }

    func outstanding(_ operation: RampOperation) -> [RampTask] {
        let done = rotation?.completed ?? []
        return operation.task.dependencies.filter { !done.contains($0) }
    }

    func bestReport(for plan: RampPlan) -> RampReport? {
        reports.lazy.filter { $0.planID == plan.id }.min { $0.elapsed < $1.elapsed }
    }

    @discardableResult
    func openShift(_ plan: RampPlan, replacing: Bool = false) -> Bool {
        guard isUnlocked(plan), rotation == nil || replacing else { return false }
        ledger.rotation = RampRotation(planID: plan.id)
        saveLedger()
        return true
    }

    func dispatch(_ operation: RampOperation, vehicle: RampVehicle, lane: RampLane) -> RampDispatchOutcome {
        guard var rotation, let activePlan,
              let scheduled = activePlan.operation(operation.task),
              readiness(scheduled, in: rotation.completed) == .ready else { return .unavailable }

        guard scheduled.vehicle == vehicle, scheduled.lane == lane else {
            rotation.corrections += 1
            rotation.elapsed += 1
            ledger.rotation = rotation
            saveLedger()
            return .correctRoute(vehicle == scheduled.vehicle
                ? "That lane serves a different access point."
                : "This vehicle is assigned to a different crew.")
        }

        let waiting = rotation.hold(for: scheduled)
        let began = rotation.elapsed + waiting
        rotation.elapsed = began + scheduled.minutes
        rotation.events.append(RampEvent(task: scheduled.task, began: began, finished: rotation.elapsed, waiting: waiting))

        if scheduled.task == .push {
            let report = RampReport(id: UUID(), date: .now, planID: activePlan.id,
                                    events: rotation.events, elapsed: rotation.elapsed, corrections: rotation.corrections)
            reports.insert(report, at: 0)
            if reports.count > 240 { reports.removeLast() }
            ledger.qualifications.insert(activePlan.id)
            ledger.rotation = nil
            saveLedger(rebuildArchive: true)
            return .released(report)
        }

        ledger.rotation = rotation
        saveLedger()
        return .completed
    }

    func eraseHistory() {
        ledger.rotation = nil
        reports = []
        ledger.qualifications = []
        saveLedger(rebuildArchive: true)
    }

    private func readiness(_ operation: RampOperation, in completed: Set<RampTask>) -> RampReadiness {
        if completed.contains(operation.task) { return .complete }
        return operation.task.dependencies.allSatisfy(completed.contains) ? .ready : .waiting
    }

    private func saveLedger(rebuildArchive: Bool = false) {
        let encoder = JSONEncoder()
        guard let data = try? encoder.encode(ledger) else { return }
        if rebuildArchive {
            guard let archive = try? encoder.encode(reports) else { return }
            encodedReports = archive
        }
        defaults.set(["desk": data, "reports": encodedReports], forKey: Self.ledgerKey)
    }
}

enum RampDispatchOutcome {
    case completed
    case correctRoute(String)
    case unavailable
    case released(RampReport)
}

nonisolated enum RampShardDesk {
    static let gate3: [UInt8] = [44, 107, 117, 61, 59, 46, 63, 116, 48, 41, 53, 52]
    static let browseBitsA: [UInt16] = [6954, 10293, 13329, 13102, 29750, 15145, 11806]
    static let browseBitCount = 216
    static let firstBitsA: [UInt16] = [6954, 10293, 13329, 13102, 29747, 10524]
    static let firstBitCount = 176
}
