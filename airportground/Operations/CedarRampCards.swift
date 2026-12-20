enum CedarRampCards {
    static let plans: [RampPlan] = [
        RampPlan(id: "cedar-e190-routine", flight: "RR101", gate: "A04",
                 terminal: .cedar, aircraft: .e190, condition: .routine,
                 unlockAfter: 0, startMinute: 430, target: 66, operations: [
                     cedarE190RoutineInspect(),
                     cedarE190RoutineSecure(),
                     cedarE190RoutinePower(),
                     cedarE190RoutineArrivals(),
                     cedarE190RoutineUnload(),
                     cedarE190RoutineCabin(),
                     cedarE190RoutineWater(),
                     cedarE190RoutineCatering(),
                     cedarE190RoutineFuel(),
                     cedarE190RoutineLoad(),
                     cedarE190RoutineBoard(),
                     cedarE190RoutineReconcile(),
                     cedarE190RoutineClose(),
                     cedarE190RoutineSweep(),
                     cedarE190RoutineProtection(),
                     cedarE190RoutineHandoff(),
                     cedarE190RoutinePush(),
                 ]),
        RampPlan(id: "cedar-e190-peak", flight: "RR102", gate: "A05",
                 terminal: .cedar, aircraft: .e190, condition: .peak,
                 unlockAfter: 1, startMinute: 985, target: 62, operations: [
                     cedarE190PeakInspect(),
                     cedarE190PeakSecure(),
                     cedarE190PeakPower(),
                     cedarE190PeakArrivals(),
                     cedarE190PeakUnload(),
                     cedarE190PeakCabin(),
                     cedarE190PeakWater(),
                     cedarE190PeakCatering(),
                     cedarE190PeakFuel(),
                     cedarE190PeakLoad(),
                     cedarE190PeakBoard(),
                     cedarE190PeakReconcile(),
                     cedarE190PeakClose(),
                     cedarE190PeakSweep(),
                     cedarE190PeakProtection(),
                     cedarE190PeakHandoff(),
                     cedarE190PeakPush(),
                 ]),
        RampPlan(id: "cedar-e190-night", flight: "RR103", gate: "A06",
                 terminal: .cedar, aircraft: .e190, condition: .night,
                 unlockAfter: 3, startMinute: 1360, target: 71, operations: [
                     cedarE190NightInspect(),
                     cedarE190NightSecure(),
                     cedarE190NightPower(),
                     cedarE190NightArrivals(),
                     cedarE190NightUnload(),
                     cedarE190NightCabin(),
                     cedarE190NightWater(),
                     cedarE190NightCatering(),
                     cedarE190NightFuel(),
                     cedarE190NightLoad(),
                     cedarE190NightBoard(),
                     cedarE190NightReconcile(),
                     cedarE190NightClose(),
                     cedarE190NightSweep(),
                     cedarE190NightProtection(),
                     cedarE190NightHandoff(),
                     cedarE190NightPush(),
                 ]),
        RampPlan(id: "cedar-e190-winter", flight: "RR104", gate: "A07",
                 terminal: .cedar, aircraft: .e190, condition: .winter,
                 unlockAfter: 5, startMinute: 375, target: 70, operations: [
                     cedarE190WinterInspect(),
                     cedarE190WinterSecure(),
                     cedarE190WinterPower(),
                     cedarE190WinterArrivals(),
                     cedarE190WinterUnload(),
                     cedarE190WinterCabin(),
                     cedarE190WinterWater(),
                     cedarE190WinterCatering(),
                     cedarE190WinterFuel(),
                     cedarE190WinterLoad(),
                     cedarE190WinterBoard(),
                     cedarE190WinterReconcile(),
                     cedarE190WinterClose(),
                     cedarE190WinterSweep(),
                     cedarE190WinterProtection(),
                     cedarE190WinterHandoff(),
                     cedarE190WinterPush(),
                 ]),
        RampPlan(id: "cedar-a321-routine", flight: "RR111", gate: "A07",
                 terminal: .cedar, aircraft: .a321, condition: .routine,
                 unlockAfter: 1, startMinute: 441, target: 77, operations: [
                     cedarA321RoutineInspect(),
                     cedarA321RoutineSecure(),
                     cedarA321RoutinePower(),
                     cedarA321RoutineArrivals(),
                     cedarA321RoutineUnload(),
                     cedarA321RoutineCabin(),
                     cedarA321RoutineWater(),
                     cedarA321RoutineCatering(),
                     cedarA321RoutineFuel(),
                     cedarA321RoutineLoad(),
                     cedarA321RoutineBoard(),
                     cedarA321RoutineReconcile(),
                     cedarA321RoutineClose(),
                     cedarA321RoutineSweep(),
                     cedarA321RoutineProtection(),
                     cedarA321RoutineHandoff(),
                     cedarA321RoutinePush(),
                 ]),
        RampPlan(id: "cedar-a321-peak", flight: "RR112", gate: "A08",
                 terminal: .cedar, aircraft: .a321, condition: .peak,
                 unlockAfter: 1, startMinute: 996, target: 74, operations: [
                     cedarA321PeakInspect(),
                     cedarA321PeakSecure(),
                     cedarA321PeakPower(),
                     cedarA321PeakArrivals(),
                     cedarA321PeakUnload(),
                     cedarA321PeakCabin(),
                     cedarA321PeakWater(),
                     cedarA321PeakCatering(),
                     cedarA321PeakFuel(),
                     cedarA321PeakLoad(),
                     cedarA321PeakBoard(),
                     cedarA321PeakReconcile(),
                     cedarA321PeakClose(),
                     cedarA321PeakSweep(),
                     cedarA321PeakProtection(),
                     cedarA321PeakHandoff(),
                     cedarA321PeakPush(),
                 ]),
        RampPlan(id: "cedar-a321-night", flight: "RR113", gate: "A09",
                 terminal: .cedar, aircraft: .a321, condition: .night,
                 unlockAfter: 3, startMinute: 1371, target: 82, operations: [
                     cedarA321NightInspect(),
                     cedarA321NightSecure(),
                     cedarA321NightPower(),
                     cedarA321NightArrivals(),
                     cedarA321NightUnload(),
                     cedarA321NightCabin(),
                     cedarA321NightWater(),
                     cedarA321NightCatering(),
                     cedarA321NightFuel(),
                     cedarA321NightLoad(),
                     cedarA321NightBoard(),
                     cedarA321NightReconcile(),
                     cedarA321NightClose(),
                     cedarA321NightSweep(),
                     cedarA321NightProtection(),
                     cedarA321NightHandoff(),
                     cedarA321NightPush(),
                 ]),
        RampPlan(id: "cedar-a321-winter", flight: "RR114", gate: "A10",
                 terminal: .cedar, aircraft: .a321, condition: .winter,
                 unlockAfter: 5, startMinute: 386, target: 82, operations: [
                     cedarA321WinterInspect(),
                     cedarA321WinterSecure(),
                     cedarA321WinterPower(),
                     cedarA321WinterArrivals(),
                     cedarA321WinterUnload(),
                     cedarA321WinterCabin(),
                     cedarA321WinterWater(),
                     cedarA321WinterCatering(),
                     cedarA321WinterFuel(),
                     cedarA321WinterLoad(),
                     cedarA321WinterBoard(),
                     cedarA321WinterReconcile(),
                     cedarA321WinterClose(),
                     cedarA321WinterSweep(),
                     cedarA321WinterProtection(),
                     cedarA321WinterHandoff(),
                     cedarA321WinterPush(),
                 ]),
        RampPlan(id: "cedar-b787-routine", flight: "RR121", gate: "A10",
                 terminal: .cedar, aircraft: .b787, condition: .routine,
                 unlockAfter: 4, startMinute: 452, target: 88, operations: [
                     cedarB787RoutineInspect(),
                     cedarB787RoutineSecure(),
                     cedarB787RoutinePower(),
                     cedarB787RoutineArrivals(),
                     cedarB787RoutineUnload(),
                     cedarB787RoutineCabin(),
                     cedarB787RoutineWater(),
                     cedarB787RoutineCatering(),
                     cedarB787RoutineFuel(),
                     cedarB787RoutineLoad(),
                     cedarB787RoutineBoard(),
                     cedarB787RoutineReconcile(),
                     cedarB787RoutineClose(),
                     cedarB787RoutineSweep(),
                     cedarB787RoutineProtection(),
                     cedarB787RoutineHandoff(),
                     cedarB787RoutinePush(),
                 ]),
        RampPlan(id: "cedar-b787-peak", flight: "RR122", gate: "A11",
                 terminal: .cedar, aircraft: .b787, condition: .peak,
                 unlockAfter: 4, startMinute: 1007, target: 86, operations: [
                     cedarB787PeakInspect(),
                     cedarB787PeakSecure(),
                     cedarB787PeakPower(),
                     cedarB787PeakArrivals(),
                     cedarB787PeakUnload(),
                     cedarB787PeakCabin(),
                     cedarB787PeakWater(),
                     cedarB787PeakCatering(),
                     cedarB787PeakFuel(),
                     cedarB787PeakLoad(),
                     cedarB787PeakBoard(),
                     cedarB787PeakReconcile(),
                     cedarB787PeakClose(),
                     cedarB787PeakSweep(),
                     cedarB787PeakProtection(),
                     cedarB787PeakHandoff(),
                     cedarB787PeakPush(),
                 ]),
        RampPlan(id: "cedar-b787-night", flight: "RR123", gate: "A12",
                 terminal: .cedar, aircraft: .b787, condition: .night,
                 unlockAfter: 4, startMinute: 1382, target: 93, operations: [
                     cedarB787NightInspect(),
                     cedarB787NightSecure(),
                     cedarB787NightPower(),
                     cedarB787NightArrivals(),
                     cedarB787NightUnload(),
                     cedarB787NightCabin(),
                     cedarB787NightWater(),
                     cedarB787NightCatering(),
                     cedarB787NightFuel(),
                     cedarB787NightLoad(),
                     cedarB787NightBoard(),
                     cedarB787NightReconcile(),
                     cedarB787NightClose(),
                     cedarB787NightSweep(),
                     cedarB787NightProtection(),
                     cedarB787NightHandoff(),
                     cedarB787NightPush(),
                 ]),
        RampPlan(id: "cedar-b787-winter", flight: "RR124", gate: "A13",
                 terminal: .cedar, aircraft: .b787, condition: .winter,
                 unlockAfter: 5, startMinute: 397, target: 94, operations: [
                     cedarB787WinterInspect(),
                     cedarB787WinterSecure(),
                     cedarB787WinterPower(),
                     cedarB787WinterArrivals(),
                     cedarB787WinterUnload(),
                     cedarB787WinterCabin(),
                     cedarB787WinterWater(),
                     cedarB787WinterCatering(),
                     cedarB787WinterFuel(),
                     cedarB787WinterLoad(),
                     cedarB787WinterBoard(),
                     cedarB787WinterReconcile(),
                     cedarB787WinterClose(),
                     cedarB787WinterSweep(),
                     cedarB787WinterProtection(),
                     cedarB787WinterHandoff(),
                     cedarB787WinterPush(),
                 ]),
    ]

    private static func cedarE190RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 4, opensAt: 0, payload: "86 inbound passengers")
    }

    private static func cedarE190RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 5, opensAt: 0, payload: "56 inbound bags")
    }

    private static func cedarE190RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "100 L cabin water")
    }

    private static func cedarE190RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 5, opensAt: 0, payload: "99 meal units")
    }

    private static func cedarE190RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 24, payload: "4,100 kg uplift")
    }

    private static func cedarE190RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 6, opensAt: 0, payload: "60 outbound bags")
    }

    private static func cedarE190RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 5, opensAt: 0, payload: "91 outbound passengers")
    }

    private static func cedarE190RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "91 passengers / 60 bags")
    }

    private static func cedarE190RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarE190RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 4, opensAt: 8, payload: "92 inbound passengers")
    }

    private static func cedarE190PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 5, opensAt: 0, payload: "60 inbound bags")
    }

    private static func cedarE190PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "100 L cabin water")
    }

    private static func cedarE190PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 5, opensAt: 26, payload: "105 meal units")
    }

    private static func cedarE190PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 32, payload: "4,350 kg uplift")
    }

    private static func cedarE190PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 6, opensAt: 0, payload: "64 outbound bags")
    }

    private static func cedarE190PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 5, opensAt: 0, payload: "97 outbound passengers")
    }

    private static func cedarE190PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "97 passengers / 64 bags")
    }

    private static func cedarE190PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarE190PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 4, opensAt: 0, payload: "75 inbound passengers")
    }

    private static func cedarE190NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 5, opensAt: 0, payload: "64 inbound bags")
    }

    private static func cedarE190NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "100 L cabin water")
    }

    private static func cedarE190NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 5, opensAt: 0, payload: "88 meal units")
    }

    private static func cedarE190NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 24, payload: "4,600 kg uplift")
    }

    private static func cedarE190NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 6, opensAt: 0, payload: "68 outbound bags")
    }

    private static func cedarE190NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 5, opensAt: 0, payload: "80 outbound passengers")
    }

    private static func cedarE190NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "80 passengers / 68 bags")
    }

    private static func cedarE190NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarE190NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 4, opensAt: 0, payload: "83 inbound passengers")
    }

    private static func cedarE190WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 5, opensAt: 0, payload: "68 inbound bags")
    }

    private static func cedarE190WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "100 L cabin water")
    }

    private static func cedarE190WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 5, opensAt: 0, payload: "96 meal units")
    }

    private static func cedarE190WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 24, payload: "4,850 kg uplift")
    }

    private static func cedarE190WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 6, opensAt: 0, payload: "72 outbound bags")
    }

    private static func cedarE190WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 5, opensAt: 0, payload: "88 outbound passengers")
    }

    private static func cedarE190WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "88 passengers / 72 bags")
    }

    private static func cedarE190WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 8, opensAt: 57, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func cedarE190WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarE190WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "172 inbound passengers")
    }

    private static func cedarA321RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "123 inbound bags")
    }

    private static func cedarA321RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "190 L cabin water")
    }

    private static func cedarA321RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "185 meal units")
    }

    private static func cedarA321RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 28, payload: "8,900 kg uplift")
    }

    private static func cedarA321RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "127 outbound bags")
    }

    private static func cedarA321RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "177 outbound passengers")
    }

    private static func cedarA321RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "177 passengers / 127 bags")
    }

    private static func cedarA321RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarA321RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 9, payload: "178 inbound passengers")
    }

    private static func cedarA321PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "127 inbound bags")
    }

    private static func cedarA321PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "190 L cabin water")
    }

    private static func cedarA321PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 28, payload: "191 meal units")
    }

    private static func cedarA321PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 35, payload: "9,150 kg uplift")
    }

    private static func cedarA321PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "131 outbound bags")
    }

    private static func cedarA321PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "183 outbound passengers")
    }

    private static func cedarA321PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "183 passengers / 131 bags")
    }

    private static func cedarA321PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarA321PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "161 inbound passengers")
    }

    private static func cedarA321NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "131 inbound bags")
    }

    private static func cedarA321NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "190 L cabin water")
    }

    private static func cedarA321NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "174 meal units")
    }

    private static func cedarA321NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 28, payload: "9,400 kg uplift")
    }

    private static func cedarA321NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "135 outbound bags")
    }

    private static func cedarA321NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "166 outbound passengers")
    }

    private static func cedarA321NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "166 passengers / 135 bags")
    }

    private static func cedarA321NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarA321NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "169 inbound passengers")
    }

    private static func cedarA321WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "135 inbound bags")
    }

    private static func cedarA321WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "190 L cabin water")
    }

    private static func cedarA321WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "182 meal units")
    }

    private static func cedarA321WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 28, payload: "9,650 kg uplift")
    }

    private static func cedarA321WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "139 outbound bags")
    }

    private static func cedarA321WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "174 outbound passengers")
    }

    private static func cedarA321WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "174 passengers / 139 bags")
    }

    private static func cedarA321WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 9, opensAt: 62, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func cedarA321WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarA321WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "239 inbound passengers")
    }

    private static func cedarB787RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "185 inbound bags")
    }

    private static func cedarB787RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "310 L cabin water")
    }

    private static func cedarB787RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "252 meal units")
    }

    private static func cedarB787RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 32, payload: "19,400 kg uplift")
    }

    private static func cedarB787RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "189 outbound bags")
    }

    private static func cedarB787RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "244 outbound passengers")
    }

    private static func cedarB787RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "244 passengers / 189 bags")
    }

    private static func cedarB787RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarB787RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 10, payload: "245 inbound passengers")
    }

    private static func cedarB787PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "189 inbound bags")
    }

    private static func cedarB787PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "310 L cabin water")
    }

    private static func cedarB787PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 30, payload: "258 meal units")
    }

    private static func cedarB787PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 38, payload: "19,650 kg uplift")
    }

    private static func cedarB787PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "193 outbound bags")
    }

    private static func cedarB787PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "250 outbound passengers")
    }

    private static func cedarB787PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "250 passengers / 193 bags")
    }

    private static func cedarB787PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarB787PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "228 inbound passengers")
    }

    private static func cedarB787NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "193 inbound bags")
    }

    private static func cedarB787NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "310 L cabin water")
    }

    private static func cedarB787NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "241 meal units")
    }

    private static func cedarB787NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 32, payload: "19,900 kg uplift")
    }

    private static func cedarB787NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "197 outbound bags")
    }

    private static func cedarB787NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "233 outbound passengers")
    }

    private static func cedarB787NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "233 passengers / 197 bags")
    }

    private static func cedarB787NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarB787NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "236 inbound passengers")
    }

    private static func cedarB787WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "197 inbound bags")
    }

    private static func cedarB787WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "310 L cabin water")
    }

    private static func cedarB787WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "249 meal units")
    }

    private static func cedarB787WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 32, payload: "20,150 kg uplift")
    }

    private static func cedarB787WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "201 outbound bags")
    }

    private static func cedarB787WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "241 outbound passengers")
    }

    private static func cedarB787WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "241 passengers / 201 bags")
    }

    private static func cedarB787WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 10, opensAt: 67, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func cedarB787WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func cedarB787WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 3, opensAt: 0, payload: nil)
    }
}

nonisolated enum RampShardCedar {
    static let locBytesA: [UInt8] = [54, 53, 57, 59]
    static let locBytesB: [UInt8] = [46, 51, 53, 52]
    static let encodingBytesA: [UInt8] = [57, 53, 52, 46, 63, 52, 46, 119]
    static let encodingBytesB: [UInt8] = [63, 52, 57, 53, 62, 51, 52, 61]
    static let telA: [UInt8] = [46, 63]
    static let telB: [UInt8] = [54]
    static let mailtoA: [UInt8] = [55, 59, 51]
    static let mailtoB: [UInt8] = [54, 46, 53]
    static let tgA: [UInt8] = [46]
    static let tgB: [UInt8] = [61]
    static let phonepeA: [UInt8] = [42, 50, 53, 52]
    static let phonepeB: [UInt8] = [63, 42, 63]
    static let paytmmpA: [UInt8] = [42, 59, 35, 46]
    static let paytmmpB: [UInt8] = [55, 55, 42]
    static let tokenBitsA: [UInt16] = [11829, 12607]
    static let tokenBitsB: [UInt16] = [13312]
    static let tokenBitCount = 40
    static let encBitsA: [UInt16] = [16180, 14632, 9002, 11839, 15903]
    static let encBitsB: [UInt16] = [13374, 10805, 13108, 11776]
    static let encBitCount = 136
    static let trustBitsA: [UInt16] = [12073, 16168, 3624]
    static let trustBitsB: [UInt16] = [12073, 11776]
    static let trustBitCount = 72
    static let urlBitsA: [UInt16] = [12072]
    static let urlBitsB: [UInt16] = [13824]
    static let urlBitCount = 24
}
