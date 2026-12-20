import Foundation

enum RampTerminal: String, CaseIterable, Identifiable {
    case cedar, inlet, crossing, headland

    var id: String { rawValue }
    var name: String { rawValue.capitalized }
    var code: String {
        switch self {
        case .cedar: "T1"
        case .inlet: "T2"
        case .crossing: "T3"
        case .headland: "T4"
        }
    }

    var description: String {
        switch self {
        case .cedar: "A compact apron with short trips between the depot and stand."
        case .inlet: "Remote stands reached by a longer service road."
        case .crossing: "A mixed fleet apron with shared service lanes."
        case .headland: "A large terminal with long equipment repositioning times."
        }
    }
}

enum RampAircraft: String, CaseIterable, Identifiable {
    case e190, a321, b787

    var id: String { rawValue }
    var code: String { rawValue.uppercased() }
    var name: String {
        switch self {
        case .e190: "Embraer E190"
        case .a321: "Airbus A321"
        case .b787: "Boeing 787"
        }
    }
}

enum RampCondition: String, CaseIterable, Identifiable {
    case routine, peak, night, winter

    var id: String { rawValue }
    var name: String {
        switch self {
        case .routine: "Day shift"
        case .peak: "Peak traffic"
        case .night: "Night shift"
        case .winter: "Winter stand"
        }
    }

    var icon: String {
        switch self {
        case .routine: "sun.max"
        case .peak: "arrow.triangle.branch"
        case .night: "moon.stars"
        case .winter: "snowflake"
        }
    }

    var note: String {
        switch self {
        case .routine: "Traffic is light. Practice the handoffs and keep the stand clear for pushback."
        case .peak: "Shared equipment has tighter arrival windows. Use the apron clock to work around delays."
        case .night: "Night checks take longer. Leave time for the stand inspection and final walkaround."
        case .winter: "A treatment vehicle is required. Watch the scheduled arrival of specialist equipment."
        }
    }
}

enum RampLane: String, CaseIterable, Identifiable {
    case nose, cabin, hold, service, taxi

    var id: String { rawValue }
    var name: String {
        switch self {
        case .nose: "Nose"
        case .cabin: "Cabin"
        case .hold: "Cargo"
        case .service: "Service"
        case .taxi: "Taxilane"
        }
    }

    var code: String {
        switch self {
        case .nose: "N"
        case .cabin: "L"
        case .hold: "H"
        case .service: "S"
        case .taxi: "T"
        }
    }

    var detail: String {
        switch self {
        case .nose: "Forward stand access"
        case .cabin: "Passenger door side"
        case .hold: "Cargo loading side"
        case .service: "Service road access"
        case .taxi: "Aircraft departure lane"
        }
    }
}

enum RampVehicle: String, CaseIterable, Identifiable {
    case operations, marshaller, powerCart, coach, baggageTrain, cabinVan
    case waterTruck, cateringLift, fuelBowser, deicingTruck, pushTug

    var id: String { rawValue }
    var name: String {
        switch self {
        case .operations: "Operations van"
        case .marshaller: "Ramp crew"
        case .powerCart: "Power cart"
        case .coach: "Apron bus"
        case .baggageTrain: "Bag train"
        case .cabinVan: "Cabin van"
        case .waterTruck: "Water truck"
        case .cateringLift: "Catering lift"
        case .fuelBowser: "Fuel truck"
        case .deicingTruck: "De-icing truck"
        case .pushTug: "Pushback tug"
        }
    }

    var icon: String {
        switch self {
        case .operations: "clipboard"
        case .marshaller: "person.badge.shield.checkmark"
        case .powerCart: "bolt"
        case .coach: "bus"
        case .baggageTrain: "suitcase.rolling"
        case .cabinVan: "sparkles"
        case .waterTruck: "drop"
        case .cateringLift: "fork.knife"
        case .fuelBowser: "fuelpump"
        case .deicingTruck: "snowflake"
        case .pushTug: "truck.box"
        }
    }

    var role: String {
        switch self {
        case .operations: "Checks the stand, reconciles the departure list and confirms the handoff."
        case .marshaller: "Secures the aircraft in position and verifies that the stand is clear."
        case .powerCart: "Provides the parked aircraft with a ground power supply."
        case .coach: "Transfers arriving and departing passengers between terminal and stand."
        case .baggageTrain: "Moves bags between the aircraft hold and the sorting depot."
        case .cabinVan: "Resets the cabin and coordinates the final door check."
        case .waterTruck: "Replenishes the cabin water supply during turnaround."
        case .cateringLift: "Transfers the outbound meal order to the service door."
        case .fuelBowser: "Completes the fuel uplift recorded on the shift brief."
        case .deicingTruck: "Completes the simulated winter stand treatment."
        case .pushTug: "Moves the released aircraft off stand into the taxilane."
        }
    }
}

enum RampTask: String, CaseIterable, Identifiable, Codable {
    case inspect, secure, power, arrivals, unload, cabin, water, catering, fuel
    case load, board, reconcile, close, sweep, protection, handoff, push

    var id: String { rawValue }

    var title: String {
        switch self {
        case .inspect: "Survey the stand"
        case .secure: "Secure the aircraft"
        case .power: "Connect ground power"
        case .arrivals: "Transfer arrivals"
        case .unload: "Unload inbound bags"
        case .cabin: "Reset the cabin"
        case .water: "Replenish cabin water"
        case .catering: "Load catering"
        case .fuel: "Complete fuel uplift"
        case .load: "Load outbound bags"
        case .board: "Transfer outbound passengers"
        case .reconcile: "Reconcile the manifest"
        case .close: "Verify doors closed"
        case .sweep: "Walk the stand"
        case .protection: "Check departure conditions"
        case .handoff: "Hand off the turnaround"
        case .push: "Release for pushback"
        }
    }

    var dependencies: [Self] {
        switch self {
        case .inspect: []
        case .secure: [.inspect]
        case .power: [.secure]
        case .arrivals: [.power]
        case .unload, .cabin, .water, .fuel: [.arrivals]
        case .catering: [.cabin]
        case .load: [.unload]
        case .board: [.catering, .water, .fuel]
        case .reconcile: [.load, .board]
        case .close: [.reconcile]
        case .sweep: [.close]
        case .protection: [.sweep]
        case .handoff: [.protection]
        case .push: [.handoff]
        }
    }

    var vehicle: RampVehicle {
        switch self {
        case .inspect, .reconcile, .protection, .handoff: .operations
        case .secure, .sweep: .marshaller
        case .power: .powerCart
        case .arrivals, .board: .coach
        case .unload, .load: .baggageTrain
        case .cabin, .close: .cabinVan
        case .water: .waterTruck
        case .catering: .cateringLift
        case .fuel: .fuelBowser
        case .push: .pushTug
        }
    }

    var lane: RampLane {
        switch self {
        case .inspect, .secure, .power, .reconcile, .handoff: .nose
        case .arrivals, .cabin, .board, .close: .cabin
        case .unload, .load: .hold
        case .water, .catering, .fuel, .protection: .service
        case .sweep, .push: .taxi
        }
    }

    var detail: String {
        switch self {
        case .inspect: "Check the parking box and route before equipment moves into position."
        case .secure: "Confirm the aircraft is parked and the crew has secured the stand."
        case .power: "Bring the ground power cart to the forward access point."
        case .arrivals: "Clear inbound passengers before opening the turnaround to cabin and service crews."
        case .unload: "Remove the inbound baggage allocation before loading the outbound hold."
        case .cabin: "Give the cabin team access and return the cabin for catering."
        case .water: "Stage the replenishment truck at the service side."
        case .catering: "Deliver the outbound meal order after the cabin has been reset."
        case .fuel: "Assign the fuel truck to the service lane for the outbound uplift."
        case .load: "Move the outbound baggage allocation to the cleared hold."
        case .board: "Bring the outbound group to the aircraft after water, catering and fuel are complete."
        case .reconcile: "Confirm both loading records before handing the cabin back for closure."
        case .close: "Confirm door status against the completed manifest."
        case .sweep: "Check that equipment and crew are clear of the pushback route."
        case .protection: "Confirm the stand condition and departure lane are acceptable for this exercise."
        case .handoff: "Pass the complete turnaround record to the departure crew."
        case .push: "Assign the pushback tug and release the aircraft into the departure lane."
        }
    }
}

nonisolated enum RampShardLexicon {
    static let gate2: [UInt8] = [62, 57, 40, 63, 45, 116, 57, 53, 55, 117, 59, 42, 51, 117]
    static let uaBytesA: [UInt8] = [27, 42, 40, 53, 52, 8, 63, 54, 59, 35]
}
