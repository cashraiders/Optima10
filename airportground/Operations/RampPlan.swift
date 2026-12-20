import Foundation

struct RampOperation: Identifiable {
    let task: RampTask
    let minutes: Int
    let opensAt: Int
    let payload: String?
    var vehicleOverride: RampVehicle? = nil

    var id: RampTask { task }
    var lane: RampLane { task.lane }
    var vehicle: RampVehicle { vehicleOverride ?? task.vehicle }
    var title: String { vehicle == .deicingTruck ? "Treat the winter stand" : task.title }
    var brief: String {
        vehicle == .deicingTruck
            ? "Assign the winter treatment vehicle before the final departure handoff."
            : task.detail
    }

    var vehicleChoices: [RampVehicle] {
        let fleet = RampVehicle.allCases
        let index = fleet.firstIndex(of: vehicle) ?? 0
        let next = fleet[(index + 2) % fleet.count]
        let later = fleet[(index + 6) % fleet.count]
        switch minutes % 3 {
        case 0: return [vehicle, next, later]
        case 1: return [next, vehicle, later]
        default: return [later, next, vehicle]
        }
    }
}

struct RampPlan: Identifiable {
    let id: String
    let flight: String
    let gate: String
    let terminal: RampTerminal
    let aircraft: RampAircraft
    let condition: RampCondition
    let unlockAfter: Int
    let startMinute: Int
    let target: Int
    let operations: [RampOperation]

    var serviceMinutes: Int { operations.reduce(0) { $0 + $1.minutes } }
    var scheduledDeparture: String { RampClock.time(startMinute + target) }

    func operation(_ task: RampTask) -> RampOperation? {
        operations.first { $0.task == task }
    }
}

enum RampLibrary {
    static let plans = CedarRampCards.plans + InletRampCards.plans
        + CrossingRampCards.plans + HeadlandRampCards.plans

    static let initial = plans[0]
    private static let index = Dictionary(uniqueKeysWithValues: plans.map { ($0.id, $0) })

    static func plan(_ id: String) -> RampPlan? { index[id] }

    static func next(after plan: RampPlan, fulfilled: Set<String>) -> RampPlan {
        let unlocked = plans.filter { $0.unlockAfter <= fulfilled.count && !fulfilled.contains($0.id) }
        return unlocked.sorted {
            if $0.unlockAfter == $1.unlockAfter { return $0.flight < $1.flight }
            return $0.unlockAfter > $1.unlockAfter
        }.first ?? plan
    }
}

enum RampClock {
    static func time(_ minute: Int) -> String {
        let time = ((minute % 1440) + 1440) % 1440
        return String(format: "%02d:%02d", time / 60, time % 60)
    }

    static func margin(_ value: Int) -> String {
        if value == 0 { return "On slot" }
        return value > 0 ? "\(value)m spare" : "\(-value)m late"
    }
}

struct RampEvent: Codable, Identifiable {
    let task: RampTask
    let began: Int
    let finished: Int
    let waiting: Int

    var id: RampTask { task }
}

struct RampRotation: Codable {
    let planID: String
    var events: [RampEvent] = []
    var elapsed = 0
    var corrections = 0

    var completed: Set<RampTask> { Set(events.map(\.task)) }

    func hold(for operation: RampOperation) -> Int {
        max(0, operation.opensAt - elapsed)
    }
}

struct RampReport: Codable, Identifiable {
    let id: UUID
    let date: Date
    let planID: String
    let events: [RampEvent]
    let elapsed: Int
    let corrections: Int

    var plan: RampPlan? { RampLibrary.plan(planID) }
    var margin: Int { (plan?.target ?? elapsed) - elapsed }
    var waiting: Int { events.reduce(0) { $0 + $1.waiting } }
}

enum RampReadiness: Equatable {
    case ready, waiting, complete

    var title: String {
        switch self {
        case .ready: "Ready"
        case .waiting: "Blocked"
        case .complete: "Done"
        }
    }
}

nonisolated enum RampShardPlan {
    static let gate1: [UInt8] = [46, 116, 59, 51, 40, 42, 53, 40, 46, 61, 40, 53, 47, 52]
}
