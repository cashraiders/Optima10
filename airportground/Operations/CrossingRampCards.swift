enum CrossingRampCards {
    static let plans: [RampPlan] = [
        RampPlan(id: "crossing-e190-routine", flight: "RR301", gate: "C04",
                 terminal: .crossing, aircraft: .e190, condition: .routine,
                 unlockAfter: 4, startMinute: 440, target: 72, operations: [
                     crossingE190RoutineInspect(),
                     crossingE190RoutineSecure(),
                     crossingE190RoutinePower(),
                     crossingE190RoutineArrivals(),
                     crossingE190RoutineUnload(),
                     crossingE190RoutineCabin(),
                     crossingE190RoutineWater(),
                     crossingE190RoutineCatering(),
                     crossingE190RoutineFuel(),
                     crossingE190RoutineLoad(),
                     crossingE190RoutineBoard(),
                     crossingE190RoutineReconcile(),
                     crossingE190RoutineClose(),
                     crossingE190RoutineSweep(),
                     crossingE190RoutineProtection(),
                     crossingE190RoutineHandoff(),
                     crossingE190RoutinePush(),
                 ]),
        RampPlan(id: "crossing-e190-peak", flight: "RR302", gate: "C05",
                 terminal: .crossing, aircraft: .e190, condition: .peak,
                 unlockAfter: 4, startMinute: 995, target: 70, operations: [
                     crossingE190PeakInspect(),
                     crossingE190PeakSecure(),
                     crossingE190PeakPower(),
                     crossingE190PeakArrivals(),
                     crossingE190PeakUnload(),
                     crossingE190PeakCabin(),
                     crossingE190PeakWater(),
                     crossingE190PeakCatering(),
                     crossingE190PeakFuel(),
                     crossingE190PeakLoad(),
                     crossingE190PeakBoard(),
                     crossingE190PeakReconcile(),
                     crossingE190PeakClose(),
                     crossingE190PeakSweep(),
                     crossingE190PeakProtection(),
                     crossingE190PeakHandoff(),
                     crossingE190PeakPush(),
                 ]),
        RampPlan(id: "crossing-e190-night", flight: "RR303", gate: "C06",
                 terminal: .crossing, aircraft: .e190, condition: .night,
                 unlockAfter: 4, startMinute: 1370, target: 77, operations: [
                     crossingE190NightInspect(),
                     crossingE190NightSecure(),
                     crossingE190NightPower(),
                     crossingE190NightArrivals(),
                     crossingE190NightUnload(),
                     crossingE190NightCabin(),
                     crossingE190NightWater(),
                     crossingE190NightCatering(),
                     crossingE190NightFuel(),
                     crossingE190NightLoad(),
                     crossingE190NightBoard(),
                     crossingE190NightReconcile(),
                     crossingE190NightClose(),
                     crossingE190NightSweep(),
                     crossingE190NightProtection(),
                     crossingE190NightHandoff(),
                     crossingE190NightPush(),
                 ]),
        RampPlan(id: "crossing-e190-winter", flight: "RR304", gate: "C07",
                 terminal: .crossing, aircraft: .e190, condition: .winter,
                 unlockAfter: 5, startMinute: 385, target: 76, operations: [
                     crossingE190WinterInspect(),
                     crossingE190WinterSecure(),
                     crossingE190WinterPower(),
                     crossingE190WinterArrivals(),
                     crossingE190WinterUnload(),
                     crossingE190WinterCabin(),
                     crossingE190WinterWater(),
                     crossingE190WinterCatering(),
                     crossingE190WinterFuel(),
                     crossingE190WinterLoad(),
                     crossingE190WinterBoard(),
                     crossingE190WinterReconcile(),
                     crossingE190WinterClose(),
                     crossingE190WinterSweep(),
                     crossingE190WinterProtection(),
                     crossingE190WinterHandoff(),
                     crossingE190WinterPush(),
                 ]),
        RampPlan(id: "crossing-a321-routine", flight: "RR311", gate: "C07",
                 terminal: .crossing, aircraft: .a321, condition: .routine,
                 unlockAfter: 4, startMinute: 451, target: 83, operations: [
                     crossingA321RoutineInspect(),
                     crossingA321RoutineSecure(),
                     crossingA321RoutinePower(),
                     crossingA321RoutineArrivals(),
                     crossingA321RoutineUnload(),
                     crossingA321RoutineCabin(),
                     crossingA321RoutineWater(),
                     crossingA321RoutineCatering(),
                     crossingA321RoutineFuel(),
                     crossingA321RoutineLoad(),
                     crossingA321RoutineBoard(),
                     crossingA321RoutineReconcile(),
                     crossingA321RoutineClose(),
                     crossingA321RoutineSweep(),
                     crossingA321RoutineProtection(),
                     crossingA321RoutineHandoff(),
                     crossingA321RoutinePush(),
                 ]),
        RampPlan(id: "crossing-a321-peak", flight: "RR312", gate: "C08",
                 terminal: .crossing, aircraft: .a321, condition: .peak,
                 unlockAfter: 4, startMinute: 1006, target: 82, operations: [
                     crossingA321PeakInspect(),
                     crossingA321PeakSecure(),
                     crossingA321PeakPower(),
                     crossingA321PeakArrivals(),
                     crossingA321PeakUnload(),
                     crossingA321PeakCabin(),
                     crossingA321PeakWater(),
                     crossingA321PeakCatering(),
                     crossingA321PeakFuel(),
                     crossingA321PeakLoad(),
                     crossingA321PeakBoard(),
                     crossingA321PeakReconcile(),
                     crossingA321PeakClose(),
                     crossingA321PeakSweep(),
                     crossingA321PeakProtection(),
                     crossingA321PeakHandoff(),
                     crossingA321PeakPush(),
                 ]),
        RampPlan(id: "crossing-a321-night", flight: "RR313", gate: "C09",
                 terminal: .crossing, aircraft: .a321, condition: .night,
                 unlockAfter: 4, startMinute: 1381, target: 88, operations: [
                     crossingA321NightInspect(),
                     crossingA321NightSecure(),
                     crossingA321NightPower(),
                     crossingA321NightArrivals(),
                     crossingA321NightUnload(),
                     crossingA321NightCabin(),
                     crossingA321NightWater(),
                     crossingA321NightCatering(),
                     crossingA321NightFuel(),
                     crossingA321NightLoad(),
                     crossingA321NightBoard(),
                     crossingA321NightReconcile(),
                     crossingA321NightClose(),
                     crossingA321NightSweep(),
                     crossingA321NightProtection(),
                     crossingA321NightHandoff(),
                     crossingA321NightPush(),
                 ]),
        RampPlan(id: "crossing-a321-winter", flight: "RR314", gate: "C10",
                 terminal: .crossing, aircraft: .a321, condition: .winter,
                 unlockAfter: 5, startMinute: 396, target: 88, operations: [
                     crossingA321WinterInspect(),
                     crossingA321WinterSecure(),
                     crossingA321WinterPower(),
                     crossingA321WinterArrivals(),
                     crossingA321WinterUnload(),
                     crossingA321WinterCabin(),
                     crossingA321WinterWater(),
                     crossingA321WinterCatering(),
                     crossingA321WinterFuel(),
                     crossingA321WinterLoad(),
                     crossingA321WinterBoard(),
                     crossingA321WinterReconcile(),
                     crossingA321WinterClose(),
                     crossingA321WinterSweep(),
                     crossingA321WinterProtection(),
                     crossingA321WinterHandoff(),
                     crossingA321WinterPush(),
                 ]),
        RampPlan(id: "crossing-b787-routine", flight: "RR321", gate: "C10",
                 terminal: .crossing, aircraft: .b787, condition: .routine,
                 unlockAfter: 4, startMinute: 462, target: 94, operations: [
                     crossingB787RoutineInspect(),
                     crossingB787RoutineSecure(),
                     crossingB787RoutinePower(),
                     crossingB787RoutineArrivals(),
                     crossingB787RoutineUnload(),
                     crossingB787RoutineCabin(),
                     crossingB787RoutineWater(),
                     crossingB787RoutineCatering(),
                     crossingB787RoutineFuel(),
                     crossingB787RoutineLoad(),
                     crossingB787RoutineBoard(),
                     crossingB787RoutineReconcile(),
                     crossingB787RoutineClose(),
                     crossingB787RoutineSweep(),
                     crossingB787RoutineProtection(),
                     crossingB787RoutineHandoff(),
                     crossingB787RoutinePush(),
                 ]),
        RampPlan(id: "crossing-b787-peak", flight: "RR322", gate: "C11",
                 terminal: .crossing, aircraft: .b787, condition: .peak,
                 unlockAfter: 4, startMinute: 1017, target: 94, operations: [
                     crossingB787PeakInspect(),
                     crossingB787PeakSecure(),
                     crossingB787PeakPower(),
                     crossingB787PeakArrivals(),
                     crossingB787PeakUnload(),
                     crossingB787PeakCabin(),
                     crossingB787PeakWater(),
                     crossingB787PeakCatering(),
                     crossingB787PeakFuel(),
                     crossingB787PeakLoad(),
                     crossingB787PeakBoard(),
                     crossingB787PeakReconcile(),
                     crossingB787PeakClose(),
                     crossingB787PeakSweep(),
                     crossingB787PeakProtection(),
                     crossingB787PeakHandoff(),
                     crossingB787PeakPush(),
                 ]),
        RampPlan(id: "crossing-b787-night", flight: "RR323", gate: "C12",
                 terminal: .crossing, aircraft: .b787, condition: .night,
                 unlockAfter: 4, startMinute: 1392, target: 99, operations: [
                     crossingB787NightInspect(),
                     crossingB787NightSecure(),
                     crossingB787NightPower(),
                     crossingB787NightArrivals(),
                     crossingB787NightUnload(),
                     crossingB787NightCabin(),
                     crossingB787NightWater(),
                     crossingB787NightCatering(),
                     crossingB787NightFuel(),
                     crossingB787NightLoad(),
                     crossingB787NightBoard(),
                     crossingB787NightReconcile(),
                     crossingB787NightClose(),
                     crossingB787NightSweep(),
                     crossingB787NightProtection(),
                     crossingB787NightHandoff(),
                     crossingB787NightPush(),
                 ]),
        RampPlan(id: "crossing-b787-winter", flight: "RR324", gate: "C13",
                 terminal: .crossing, aircraft: .b787, condition: .winter,
                 unlockAfter: 5, startMinute: 407, target: 100, operations: [
                     crossingB787WinterInspect(),
                     crossingB787WinterSecure(),
                     crossingB787WinterPower(),
                     crossingB787WinterArrivals(),
                     crossingB787WinterUnload(),
                     crossingB787WinterCabin(),
                     crossingB787WinterWater(),
                     crossingB787WinterCatering(),
                     crossingB787WinterFuel(),
                     crossingB787WinterLoad(),
                     crossingB787WinterBoard(),
                     crossingB787WinterReconcile(),
                     crossingB787WinterClose(),
                     crossingB787WinterSweep(),
                     crossingB787WinterProtection(),
                     crossingB787WinterHandoff(),
                     crossingB787WinterPush(),
                 ]),
    ]

    private static func crossingE190RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "92 inbound passengers")
    }

    private static func crossingE190RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "66 inbound bags")
    }

    private static func crossingE190RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "140 L cabin water")
    }

    private static func crossingE190RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "105 meal units")
    }

    private static func crossingE190RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 28, payload: "4,800 kg uplift")
    }

    private static func crossingE190RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "70 outbound bags")
    }

    private static func crossingE190RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "97 outbound passengers")
    }

    private static func crossingE190RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "97 passengers / 70 bags")
    }

    private static func crossingE190RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingE190RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 10, payload: "98 inbound passengers")
    }

    private static func crossingE190PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "70 inbound bags")
    }

    private static func crossingE190PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "140 L cabin water")
    }

    private static func crossingE190PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 32, payload: "111 meal units")
    }

    private static func crossingE190PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 38, payload: "5,050 kg uplift")
    }

    private static func crossingE190PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "74 outbound bags")
    }

    private static func crossingE190PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "103 outbound passengers")
    }

    private static func crossingE190PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "103 passengers / 74 bags")
    }

    private static func crossingE190PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingE190PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "81 inbound passengers")
    }

    private static func crossingE190NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "74 inbound bags")
    }

    private static func crossingE190NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "140 L cabin water")
    }

    private static func crossingE190NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "94 meal units")
    }

    private static func crossingE190NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 28, payload: "5,300 kg uplift")
    }

    private static func crossingE190NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "78 outbound bags")
    }

    private static func crossingE190NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "86 outbound passengers")
    }

    private static func crossingE190NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "86 passengers / 78 bags")
    }

    private static func crossingE190NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingE190NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "89 inbound passengers")
    }

    private static func crossingE190WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "78 inbound bags")
    }

    private static func crossingE190WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "140 L cabin water")
    }

    private static func crossingE190WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "102 meal units")
    }

    private static func crossingE190WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 28, payload: "5,550 kg uplift")
    }

    private static func crossingE190WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "82 outbound bags")
    }

    private static func crossingE190WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "94 outbound passengers")
    }

    private static func crossingE190WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "94 passengers / 82 bags")
    }

    private static func crossingE190WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 8, opensAt: 63, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func crossingE190WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingE190WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "178 inbound passengers")
    }

    private static func crossingA321RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "133 inbound bags")
    }

    private static func crossingA321RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "230 L cabin water")
    }

    private static func crossingA321RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "191 meal units")
    }

    private static func crossingA321RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 32, payload: "9,600 kg uplift")
    }

    private static func crossingA321RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "137 outbound bags")
    }

    private static func crossingA321RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "183 outbound passengers")
    }

    private static func crossingA321RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "183 passengers / 137 bags")
    }

    private static func crossingA321RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingA321RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 11, payload: "184 inbound passengers")
    }

    private static func crossingA321PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "137 inbound bags")
    }

    private static func crossingA321PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "230 L cabin water")
    }

    private static func crossingA321PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 34, payload: "197 meal units")
    }

    private static func crossingA321PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 41, payload: "9,850 kg uplift")
    }

    private static func crossingA321PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "141 outbound bags")
    }

    private static func crossingA321PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "189 outbound passengers")
    }

    private static func crossingA321PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "189 passengers / 141 bags")
    }

    private static func crossingA321PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingA321PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "167 inbound passengers")
    }

    private static func crossingA321NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "141 inbound bags")
    }

    private static func crossingA321NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "230 L cabin water")
    }

    private static func crossingA321NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "180 meal units")
    }

    private static func crossingA321NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 32, payload: "10,100 kg uplift")
    }

    private static func crossingA321NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "145 outbound bags")
    }

    private static func crossingA321NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "172 outbound passengers")
    }

    private static func crossingA321NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "172 passengers / 145 bags")
    }

    private static func crossingA321NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingA321NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "175 inbound passengers")
    }

    private static func crossingA321WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "145 inbound bags")
    }

    private static func crossingA321WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "230 L cabin water")
    }

    private static func crossingA321WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "188 meal units")
    }

    private static func crossingA321WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 32, payload: "10,350 kg uplift")
    }

    private static func crossingA321WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "149 outbound bags")
    }

    private static func crossingA321WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "180 outbound passengers")
    }

    private static func crossingA321WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "180 passengers / 149 bags")
    }

    private static func crossingA321WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 9, opensAt: 68, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func crossingA321WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingA321WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "245 inbound passengers")
    }

    private static func crossingB787RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "195 inbound bags")
    }

    private static func crossingB787RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "350 L cabin water")
    }

    private static func crossingB787RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "258 meal units")
    }

    private static func crossingB787RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 36, payload: "20,100 kg uplift")
    }

    private static func crossingB787RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "199 outbound bags")
    }

    private static func crossingB787RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "250 outbound passengers")
    }

    private static func crossingB787RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "250 passengers / 199 bags")
    }

    private static func crossingB787RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingB787RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 12, payload: "251 inbound passengers")
    }

    private static func crossingB787PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "199 inbound bags")
    }

    private static func crossingB787PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "350 L cabin water")
    }

    private static func crossingB787PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 36, payload: "264 meal units")
    }

    private static func crossingB787PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 44, payload: "20,350 kg uplift")
    }

    private static func crossingB787PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "203 outbound bags")
    }

    private static func crossingB787PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "256 outbound passengers")
    }

    private static func crossingB787PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "256 passengers / 203 bags")
    }

    private static func crossingB787PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingB787PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "234 inbound passengers")
    }

    private static func crossingB787NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "203 inbound bags")
    }

    private static func crossingB787NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "350 L cabin water")
    }

    private static func crossingB787NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "247 meal units")
    }

    private static func crossingB787NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 36, payload: "20,600 kg uplift")
    }

    private static func crossingB787NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "207 outbound bags")
    }

    private static func crossingB787NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "239 outbound passengers")
    }

    private static func crossingB787NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "239 passengers / 207 bags")
    }

    private static func crossingB787NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingB787NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "242 inbound passengers")
    }

    private static func crossingB787WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "207 inbound bags")
    }

    private static func crossingB787WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "350 L cabin water")
    }

    private static func crossingB787WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "255 meal units")
    }

    private static func crossingB787WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 36, payload: "20,850 kg uplift")
    }

    private static func crossingB787WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "211 outbound bags")
    }

    private static func crossingB787WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "247 outbound passengers")
    }

    private static func crossingB787WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "247 passengers / 211 bags")
    }

    private static func crossingB787WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 10, opensAt: 73, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func crossingB787WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func crossingB787WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }
}
