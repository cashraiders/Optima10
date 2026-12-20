enum HeadlandRampCards {
    static let plans: [RampPlan] = [
        RampPlan(id: "headland-e190-routine", flight: "RR401", gate: "D04",
                 terminal: .headland, aircraft: .e190, condition: .routine,
                 unlockAfter: 7, startMinute: 445, target: 78, operations: [
                     headlandE190RoutineInspect(),
                     headlandE190RoutineSecure(),
                     headlandE190RoutinePower(),
                     headlandE190RoutineArrivals(),
                     headlandE190RoutineUnload(),
                     headlandE190RoutineCabin(),
                     headlandE190RoutineWater(),
                     headlandE190RoutineCatering(),
                     headlandE190RoutineFuel(),
                     headlandE190RoutineLoad(),
                     headlandE190RoutineBoard(),
                     headlandE190RoutineReconcile(),
                     headlandE190RoutineClose(),
                     headlandE190RoutineSweep(),
                     headlandE190RoutineProtection(),
                     headlandE190RoutineHandoff(),
                     headlandE190RoutinePush(),
                 ]),
        RampPlan(id: "headland-e190-peak", flight: "RR402", gate: "D05",
                 terminal: .headland, aircraft: .e190, condition: .peak,
                 unlockAfter: 7, startMinute: 1000, target: 77, operations: [
                     headlandE190PeakInspect(),
                     headlandE190PeakSecure(),
                     headlandE190PeakPower(),
                     headlandE190PeakArrivals(),
                     headlandE190PeakUnload(),
                     headlandE190PeakCabin(),
                     headlandE190PeakWater(),
                     headlandE190PeakCatering(),
                     headlandE190PeakFuel(),
                     headlandE190PeakLoad(),
                     headlandE190PeakBoard(),
                     headlandE190PeakReconcile(),
                     headlandE190PeakClose(),
                     headlandE190PeakSweep(),
                     headlandE190PeakProtection(),
                     headlandE190PeakHandoff(),
                     headlandE190PeakPush(),
                 ]),
        RampPlan(id: "headland-e190-night", flight: "RR403", gate: "D06",
                 terminal: .headland, aircraft: .e190, condition: .night,
                 unlockAfter: 7, startMinute: 1375, target: 83, operations: [
                     headlandE190NightInspect(),
                     headlandE190NightSecure(),
                     headlandE190NightPower(),
                     headlandE190NightArrivals(),
                     headlandE190NightUnload(),
                     headlandE190NightCabin(),
                     headlandE190NightWater(),
                     headlandE190NightCatering(),
                     headlandE190NightFuel(),
                     headlandE190NightLoad(),
                     headlandE190NightBoard(),
                     headlandE190NightReconcile(),
                     headlandE190NightClose(),
                     headlandE190NightSweep(),
                     headlandE190NightProtection(),
                     headlandE190NightHandoff(),
                     headlandE190NightPush(),
                 ]),
        RampPlan(id: "headland-e190-winter", flight: "RR404", gate: "D07",
                 terminal: .headland, aircraft: .e190, condition: .winter,
                 unlockAfter: 7, startMinute: 390, target: 82, operations: [
                     headlandE190WinterInspect(),
                     headlandE190WinterSecure(),
                     headlandE190WinterPower(),
                     headlandE190WinterArrivals(),
                     headlandE190WinterUnload(),
                     headlandE190WinterCabin(),
                     headlandE190WinterWater(),
                     headlandE190WinterCatering(),
                     headlandE190WinterFuel(),
                     headlandE190WinterLoad(),
                     headlandE190WinterBoard(),
                     headlandE190WinterReconcile(),
                     headlandE190WinterClose(),
                     headlandE190WinterSweep(),
                     headlandE190WinterProtection(),
                     headlandE190WinterHandoff(),
                     headlandE190WinterPush(),
                 ]),
        RampPlan(id: "headland-a321-routine", flight: "RR411", gate: "D07",
                 terminal: .headland, aircraft: .a321, condition: .routine,
                 unlockAfter: 7, startMinute: 456, target: 89, operations: [
                     headlandA321RoutineInspect(),
                     headlandA321RoutineSecure(),
                     headlandA321RoutinePower(),
                     headlandA321RoutineArrivals(),
                     headlandA321RoutineUnload(),
                     headlandA321RoutineCabin(),
                     headlandA321RoutineWater(),
                     headlandA321RoutineCatering(),
                     headlandA321RoutineFuel(),
                     headlandA321RoutineLoad(),
                     headlandA321RoutineBoard(),
                     headlandA321RoutineReconcile(),
                     headlandA321RoutineClose(),
                     headlandA321RoutineSweep(),
                     headlandA321RoutineProtection(),
                     headlandA321RoutineHandoff(),
                     headlandA321RoutinePush(),
                 ]),
        RampPlan(id: "headland-a321-peak", flight: "RR412", gate: "D08",
                 terminal: .headland, aircraft: .a321, condition: .peak,
                 unlockAfter: 7, startMinute: 1011, target: 89, operations: [
                     headlandA321PeakInspect(),
                     headlandA321PeakSecure(),
                     headlandA321PeakPower(),
                     headlandA321PeakArrivals(),
                     headlandA321PeakUnload(),
                     headlandA321PeakCabin(),
                     headlandA321PeakWater(),
                     headlandA321PeakCatering(),
                     headlandA321PeakFuel(),
                     headlandA321PeakLoad(),
                     headlandA321PeakBoard(),
                     headlandA321PeakReconcile(),
                     headlandA321PeakClose(),
                     headlandA321PeakSweep(),
                     headlandA321PeakProtection(),
                     headlandA321PeakHandoff(),
                     headlandA321PeakPush(),
                 ]),
        RampPlan(id: "headland-a321-night", flight: "RR413", gate: "D09",
                 terminal: .headland, aircraft: .a321, condition: .night,
                 unlockAfter: 7, startMinute: 1386, target: 94, operations: [
                     headlandA321NightInspect(),
                     headlandA321NightSecure(),
                     headlandA321NightPower(),
                     headlandA321NightArrivals(),
                     headlandA321NightUnload(),
                     headlandA321NightCabin(),
                     headlandA321NightWater(),
                     headlandA321NightCatering(),
                     headlandA321NightFuel(),
                     headlandA321NightLoad(),
                     headlandA321NightBoard(),
                     headlandA321NightReconcile(),
                     headlandA321NightClose(),
                     headlandA321NightSweep(),
                     headlandA321NightProtection(),
                     headlandA321NightHandoff(),
                     headlandA321NightPush(),
                 ]),
        RampPlan(id: "headland-a321-winter", flight: "RR414", gate: "D10",
                 terminal: .headland, aircraft: .a321, condition: .winter,
                 unlockAfter: 7, startMinute: 401, target: 94, operations: [
                     headlandA321WinterInspect(),
                     headlandA321WinterSecure(),
                     headlandA321WinterPower(),
                     headlandA321WinterArrivals(),
                     headlandA321WinterUnload(),
                     headlandA321WinterCabin(),
                     headlandA321WinterWater(),
                     headlandA321WinterCatering(),
                     headlandA321WinterFuel(),
                     headlandA321WinterLoad(),
                     headlandA321WinterBoard(),
                     headlandA321WinterReconcile(),
                     headlandA321WinterClose(),
                     headlandA321WinterSweep(),
                     headlandA321WinterProtection(),
                     headlandA321WinterHandoff(),
                     headlandA321WinterPush(),
                 ]),
        RampPlan(id: "headland-b787-routine", flight: "RR421", gate: "D10",
                 terminal: .headland, aircraft: .b787, condition: .routine,
                 unlockAfter: 7, startMinute: 467, target: 100, operations: [
                     headlandB787RoutineInspect(),
                     headlandB787RoutineSecure(),
                     headlandB787RoutinePower(),
                     headlandB787RoutineArrivals(),
                     headlandB787RoutineUnload(),
                     headlandB787RoutineCabin(),
                     headlandB787RoutineWater(),
                     headlandB787RoutineCatering(),
                     headlandB787RoutineFuel(),
                     headlandB787RoutineLoad(),
                     headlandB787RoutineBoard(),
                     headlandB787RoutineReconcile(),
                     headlandB787RoutineClose(),
                     headlandB787RoutineSweep(),
                     headlandB787RoutineProtection(),
                     headlandB787RoutineHandoff(),
                     headlandB787RoutinePush(),
                 ]),
        RampPlan(id: "headland-b787-peak", flight: "RR422", gate: "D11",
                 terminal: .headland, aircraft: .b787, condition: .peak,
                 unlockAfter: 7, startMinute: 1022, target: 101, operations: [
                     headlandB787PeakInspect(),
                     headlandB787PeakSecure(),
                     headlandB787PeakPower(),
                     headlandB787PeakArrivals(),
                     headlandB787PeakUnload(),
                     headlandB787PeakCabin(),
                     headlandB787PeakWater(),
                     headlandB787PeakCatering(),
                     headlandB787PeakFuel(),
                     headlandB787PeakLoad(),
                     headlandB787PeakBoard(),
                     headlandB787PeakReconcile(),
                     headlandB787PeakClose(),
                     headlandB787PeakSweep(),
                     headlandB787PeakProtection(),
                     headlandB787PeakHandoff(),
                     headlandB787PeakPush(),
                 ]),
        RampPlan(id: "headland-b787-night", flight: "RR423", gate: "D12",
                 terminal: .headland, aircraft: .b787, condition: .night,
                 unlockAfter: 7, startMinute: 1397, target: 105, operations: [
                     headlandB787NightInspect(),
                     headlandB787NightSecure(),
                     headlandB787NightPower(),
                     headlandB787NightArrivals(),
                     headlandB787NightUnload(),
                     headlandB787NightCabin(),
                     headlandB787NightWater(),
                     headlandB787NightCatering(),
                     headlandB787NightFuel(),
                     headlandB787NightLoad(),
                     headlandB787NightBoard(),
                     headlandB787NightReconcile(),
                     headlandB787NightClose(),
                     headlandB787NightSweep(),
                     headlandB787NightProtection(),
                     headlandB787NightHandoff(),
                     headlandB787NightPush(),
                 ]),
        RampPlan(id: "headland-b787-winter", flight: "RR424", gate: "D13",
                 terminal: .headland, aircraft: .b787, condition: .winter,
                 unlockAfter: 7, startMinute: 412, target: 106, operations: [
                     headlandB787WinterInspect(),
                     headlandB787WinterSecure(),
                     headlandB787WinterPower(),
                     headlandB787WinterArrivals(),
                     headlandB787WinterUnload(),
                     headlandB787WinterCabin(),
                     headlandB787WinterWater(),
                     headlandB787WinterCatering(),
                     headlandB787WinterFuel(),
                     headlandB787WinterLoad(),
                     headlandB787WinterBoard(),
                     headlandB787WinterReconcile(),
                     headlandB787WinterClose(),
                     headlandB787WinterSweep(),
                     headlandB787WinterProtection(),
                     headlandB787WinterHandoff(),
                     headlandB787WinterPush(),
                 ]),
    ]

    private static func headlandE190RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "95 inbound passengers")
    }

    private static func headlandE190RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "71 inbound bags")
    }

    private static func headlandE190RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "160 L cabin water")
    }

    private static func headlandE190RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "108 meal units")
    }

    private static func headlandE190RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 30, payload: "5,150 kg uplift")
    }

    private static func headlandE190RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "75 outbound bags")
    }

    private static func headlandE190RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "100 outbound passengers")
    }

    private static func headlandE190RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "100 passengers / 75 bags")
    }

    private static func headlandE190RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandE190RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 11, payload: "101 inbound passengers")
    }

    private static func headlandE190PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "75 inbound bags")
    }

    private static func headlandE190PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "160 L cabin water")
    }

    private static func headlandE190PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 35, payload: "114 meal units")
    }

    private static func headlandE190PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 41, payload: "5,400 kg uplift")
    }

    private static func headlandE190PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "79 outbound bags")
    }

    private static func headlandE190PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "106 outbound passengers")
    }

    private static func headlandE190PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "106 passengers / 79 bags")
    }

    private static func headlandE190PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandE190PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "84 inbound passengers")
    }

    private static func headlandE190NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "79 inbound bags")
    }

    private static func headlandE190NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "160 L cabin water")
    }

    private static func headlandE190NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "97 meal units")
    }

    private static func headlandE190NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 30, payload: "5,650 kg uplift")
    }

    private static func headlandE190NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "83 outbound bags")
    }

    private static func headlandE190NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "89 outbound passengers")
    }

    private static func headlandE190NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "89 passengers / 83 bags")
    }

    private static func headlandE190NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandE190NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "92 inbound passengers")
    }

    private static func headlandE190WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "83 inbound bags")
    }

    private static func headlandE190WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "160 L cabin water")
    }

    private static func headlandE190WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "105 meal units")
    }

    private static func headlandE190WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 30, payload: "5,900 kg uplift")
    }

    private static func headlandE190WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 8, opensAt: 0, payload: "87 outbound bags")
    }

    private static func headlandE190WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 7, opensAt: 0, payload: "97 outbound passengers")
    }

    private static func headlandE190WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "97 passengers / 87 bags")
    }

    private static func headlandE190WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 8, opensAt: 66, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func headlandE190WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandE190WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "181 inbound passengers")
    }

    private static func headlandA321RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "138 inbound bags")
    }

    private static func headlandA321RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "250 L cabin water")
    }

    private static func headlandA321RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "194 meal units")
    }

    private static func headlandA321RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 34, payload: "9,950 kg uplift")
    }

    private static func headlandA321RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "142 outbound bags")
    }

    private static func headlandA321RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "186 outbound passengers")
    }

    private static func headlandA321RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "186 passengers / 142 bags")
    }

    private static func headlandA321RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandA321RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 12, payload: "187 inbound passengers")
    }

    private static func headlandA321PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "142 inbound bags")
    }

    private static func headlandA321PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "250 L cabin water")
    }

    private static func headlandA321PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 37, payload: "200 meal units")
    }

    private static func headlandA321PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 44, payload: "10,200 kg uplift")
    }

    private static func headlandA321PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "146 outbound bags")
    }

    private static func headlandA321PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "192 outbound passengers")
    }

    private static func headlandA321PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "192 passengers / 146 bags")
    }

    private static func headlandA321PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandA321PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "170 inbound passengers")
    }

    private static func headlandA321NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "146 inbound bags")
    }

    private static func headlandA321NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "250 L cabin water")
    }

    private static func headlandA321NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "183 meal units")
    }

    private static func headlandA321NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 34, payload: "10,450 kg uplift")
    }

    private static func headlandA321NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "150 outbound bags")
    }

    private static func headlandA321NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "175 outbound passengers")
    }

    private static func headlandA321NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "175 passengers / 150 bags")
    }

    private static func headlandA321NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandA321NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "178 inbound passengers")
    }

    private static func headlandA321WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "150 inbound bags")
    }

    private static func headlandA321WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "250 L cabin water")
    }

    private static func headlandA321WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "191 meal units")
    }

    private static func headlandA321WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 34, payload: "10,700 kg uplift")
    }

    private static func headlandA321WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 10, opensAt: 0, payload: "154 outbound bags")
    }

    private static func headlandA321WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 9, opensAt: 0, payload: "183 outbound passengers")
    }

    private static func headlandA321WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "183 passengers / 154 bags")
    }

    private static func headlandA321WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 9, opensAt: 71, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func headlandA321WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandA321WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 8, opensAt: 0, payload: "248 inbound passengers")
    }

    private static func headlandB787RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 9, opensAt: 0, payload: "200 inbound bags")
    }

    private static func headlandB787RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "370 L cabin water")
    }

    private static func headlandB787RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 9, opensAt: 0, payload: "261 meal units")
    }

    private static func headlandB787RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 38, payload: "20,450 kg uplift")
    }

    private static func headlandB787RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 12, opensAt: 0, payload: "204 outbound bags")
    }

    private static func headlandB787RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 11, opensAt: 0, payload: "253 outbound passengers")
    }

    private static func headlandB787RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "253 passengers / 204 bags")
    }

    private static func headlandB787RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandB787RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 8, opensAt: 13, payload: "254 inbound passengers")
    }

    private static func headlandB787PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 9, opensAt: 0, payload: "204 inbound bags")
    }

    private static func headlandB787PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "370 L cabin water")
    }

    private static func headlandB787PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 9, opensAt: 39, payload: "267 meal units")
    }

    private static func headlandB787PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 47, payload: "20,700 kg uplift")
    }

    private static func headlandB787PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 12, opensAt: 0, payload: "208 outbound bags")
    }

    private static func headlandB787PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 11, opensAt: 0, payload: "259 outbound passengers")
    }

    private static func headlandB787PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "259 passengers / 208 bags")
    }

    private static func headlandB787PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandB787PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 8, opensAt: 0, payload: "237 inbound passengers")
    }

    private static func headlandB787NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 9, opensAt: 0, payload: "208 inbound bags")
    }

    private static func headlandB787NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "370 L cabin water")
    }

    private static func headlandB787NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 9, opensAt: 0, payload: "250 meal units")
    }

    private static func headlandB787NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 38, payload: "20,950 kg uplift")
    }

    private static func headlandB787NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 12, opensAt: 0, payload: "212 outbound bags")
    }

    private static func headlandB787NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 11, opensAt: 0, payload: "242 outbound passengers")
    }

    private static func headlandB787NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "242 passengers / 212 bags")
    }

    private static func headlandB787NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandB787NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 8, opensAt: 0, payload: "245 inbound passengers")
    }

    private static func headlandB787WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 9, opensAt: 0, payload: "212 inbound bags")
    }

    private static func headlandB787WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "370 L cabin water")
    }

    private static func headlandB787WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 9, opensAt: 0, payload: "258 meal units")
    }

    private static func headlandB787WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 38, payload: "21,200 kg uplift")
    }

    private static func headlandB787WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 12, opensAt: 0, payload: "216 outbound bags")
    }

    private static func headlandB787WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 11, opensAt: 0, payload: "250 outbound passengers")
    }

    private static func headlandB787WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "250 passengers / 216 bags")
    }

    private static func headlandB787WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 10, opensAt: 76, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func headlandB787WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func headlandB787WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 5, opensAt: 0, payload: nil)
    }
}
