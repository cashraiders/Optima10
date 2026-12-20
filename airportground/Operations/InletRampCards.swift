enum InletRampCards {
    static let plans: [RampPlan] = [
        RampPlan(id: "inlet-e190-routine", flight: "RR201", gate: "B04",
                 terminal: .inlet, aircraft: .e190, condition: .routine,
                 unlockAfter: 2, startMinute: 435, target: 72, operations: [
                     inletE190RoutineInspect(),
                     inletE190RoutineSecure(),
                     inletE190RoutinePower(),
                     inletE190RoutineArrivals(),
                     inletE190RoutineUnload(),
                     inletE190RoutineCabin(),
                     inletE190RoutineWater(),
                     inletE190RoutineCatering(),
                     inletE190RoutineFuel(),
                     inletE190RoutineLoad(),
                     inletE190RoutineBoard(),
                     inletE190RoutineReconcile(),
                     inletE190RoutineClose(),
                     inletE190RoutineSweep(),
                     inletE190RoutineProtection(),
                     inletE190RoutineHandoff(),
                     inletE190RoutinePush(),
                 ]),
        RampPlan(id: "inlet-e190-peak", flight: "RR202", gate: "B05",
                 terminal: .inlet, aircraft: .e190, condition: .peak,
                 unlockAfter: 2, startMinute: 990, target: 69, operations: [
                     inletE190PeakInspect(),
                     inletE190PeakSecure(),
                     inletE190PeakPower(),
                     inletE190PeakArrivals(),
                     inletE190PeakUnload(),
                     inletE190PeakCabin(),
                     inletE190PeakWater(),
                     inletE190PeakCatering(),
                     inletE190PeakFuel(),
                     inletE190PeakLoad(),
                     inletE190PeakBoard(),
                     inletE190PeakReconcile(),
                     inletE190PeakClose(),
                     inletE190PeakSweep(),
                     inletE190PeakProtection(),
                     inletE190PeakHandoff(),
                     inletE190PeakPush(),
                 ]),
        RampPlan(id: "inlet-e190-night", flight: "RR203", gate: "B06",
                 terminal: .inlet, aircraft: .e190, condition: .night,
                 unlockAfter: 3, startMinute: 1365, target: 77, operations: [
                     inletE190NightInspect(),
                     inletE190NightSecure(),
                     inletE190NightPower(),
                     inletE190NightArrivals(),
                     inletE190NightUnload(),
                     inletE190NightCabin(),
                     inletE190NightWater(),
                     inletE190NightCatering(),
                     inletE190NightFuel(),
                     inletE190NightLoad(),
                     inletE190NightBoard(),
                     inletE190NightReconcile(),
                     inletE190NightClose(),
                     inletE190NightSweep(),
                     inletE190NightProtection(),
                     inletE190NightHandoff(),
                     inletE190NightPush(),
                 ]),
        RampPlan(id: "inlet-e190-winter", flight: "RR204", gate: "B07",
                 terminal: .inlet, aircraft: .e190, condition: .winter,
                 unlockAfter: 5, startMinute: 380, target: 76, operations: [
                     inletE190WinterInspect(),
                     inletE190WinterSecure(),
                     inletE190WinterPower(),
                     inletE190WinterArrivals(),
                     inletE190WinterUnload(),
                     inletE190WinterCabin(),
                     inletE190WinterWater(),
                     inletE190WinterCatering(),
                     inletE190WinterFuel(),
                     inletE190WinterLoad(),
                     inletE190WinterBoard(),
                     inletE190WinterReconcile(),
                     inletE190WinterClose(),
                     inletE190WinterSweep(),
                     inletE190WinterProtection(),
                     inletE190WinterHandoff(),
                     inletE190WinterPush(),
                 ]),
        RampPlan(id: "inlet-a321-routine", flight: "RR211", gate: "B07",
                 terminal: .inlet, aircraft: .a321, condition: .routine,
                 unlockAfter: 2, startMinute: 446, target: 83, operations: [
                     inletA321RoutineInspect(),
                     inletA321RoutineSecure(),
                     inletA321RoutinePower(),
                     inletA321RoutineArrivals(),
                     inletA321RoutineUnload(),
                     inletA321RoutineCabin(),
                     inletA321RoutineWater(),
                     inletA321RoutineCatering(),
                     inletA321RoutineFuel(),
                     inletA321RoutineLoad(),
                     inletA321RoutineBoard(),
                     inletA321RoutineReconcile(),
                     inletA321RoutineClose(),
                     inletA321RoutineSweep(),
                     inletA321RoutineProtection(),
                     inletA321RoutineHandoff(),
                     inletA321RoutinePush(),
                 ]),
        RampPlan(id: "inlet-a321-peak", flight: "RR212", gate: "B08",
                 terminal: .inlet, aircraft: .a321, condition: .peak,
                 unlockAfter: 2, startMinute: 1001, target: 81, operations: [
                     inletA321PeakInspect(),
                     inletA321PeakSecure(),
                     inletA321PeakPower(),
                     inletA321PeakArrivals(),
                     inletA321PeakUnload(),
                     inletA321PeakCabin(),
                     inletA321PeakWater(),
                     inletA321PeakCatering(),
                     inletA321PeakFuel(),
                     inletA321PeakLoad(),
                     inletA321PeakBoard(),
                     inletA321PeakReconcile(),
                     inletA321PeakClose(),
                     inletA321PeakSweep(),
                     inletA321PeakProtection(),
                     inletA321PeakHandoff(),
                     inletA321PeakPush(),
                 ]),
        RampPlan(id: "inlet-a321-night", flight: "RR213", gate: "B09",
                 terminal: .inlet, aircraft: .a321, condition: .night,
                 unlockAfter: 3, startMinute: 1376, target: 88, operations: [
                     inletA321NightInspect(),
                     inletA321NightSecure(),
                     inletA321NightPower(),
                     inletA321NightArrivals(),
                     inletA321NightUnload(),
                     inletA321NightCabin(),
                     inletA321NightWater(),
                     inletA321NightCatering(),
                     inletA321NightFuel(),
                     inletA321NightLoad(),
                     inletA321NightBoard(),
                     inletA321NightReconcile(),
                     inletA321NightClose(),
                     inletA321NightSweep(),
                     inletA321NightProtection(),
                     inletA321NightHandoff(),
                     inletA321NightPush(),
                 ]),
        RampPlan(id: "inlet-a321-winter", flight: "RR214", gate: "B10",
                 terminal: .inlet, aircraft: .a321, condition: .winter,
                 unlockAfter: 5, startMinute: 391, target: 88, operations: [
                     inletA321WinterInspect(),
                     inletA321WinterSecure(),
                     inletA321WinterPower(),
                     inletA321WinterArrivals(),
                     inletA321WinterUnload(),
                     inletA321WinterCabin(),
                     inletA321WinterWater(),
                     inletA321WinterCatering(),
                     inletA321WinterFuel(),
                     inletA321WinterLoad(),
                     inletA321WinterBoard(),
                     inletA321WinterReconcile(),
                     inletA321WinterClose(),
                     inletA321WinterSweep(),
                     inletA321WinterProtection(),
                     inletA321WinterHandoff(),
                     inletA321WinterPush(),
                 ]),
        RampPlan(id: "inlet-b787-routine", flight: "RR221", gate: "B10",
                 terminal: .inlet, aircraft: .b787, condition: .routine,
                 unlockAfter: 4, startMinute: 457, target: 94, operations: [
                     inletB787RoutineInspect(),
                     inletB787RoutineSecure(),
                     inletB787RoutinePower(),
                     inletB787RoutineArrivals(),
                     inletB787RoutineUnload(),
                     inletB787RoutineCabin(),
                     inletB787RoutineWater(),
                     inletB787RoutineCatering(),
                     inletB787RoutineFuel(),
                     inletB787RoutineLoad(),
                     inletB787RoutineBoard(),
                     inletB787RoutineReconcile(),
                     inletB787RoutineClose(),
                     inletB787RoutineSweep(),
                     inletB787RoutineProtection(),
                     inletB787RoutineHandoff(),
                     inletB787RoutinePush(),
                 ]),
        RampPlan(id: "inlet-b787-peak", flight: "RR222", gate: "B11",
                 terminal: .inlet, aircraft: .b787, condition: .peak,
                 unlockAfter: 4, startMinute: 1012, target: 93, operations: [
                     inletB787PeakInspect(),
                     inletB787PeakSecure(),
                     inletB787PeakPower(),
                     inletB787PeakArrivals(),
                     inletB787PeakUnload(),
                     inletB787PeakCabin(),
                     inletB787PeakWater(),
                     inletB787PeakCatering(),
                     inletB787PeakFuel(),
                     inletB787PeakLoad(),
                     inletB787PeakBoard(),
                     inletB787PeakReconcile(),
                     inletB787PeakClose(),
                     inletB787PeakSweep(),
                     inletB787PeakProtection(),
                     inletB787PeakHandoff(),
                     inletB787PeakPush(),
                 ]),
        RampPlan(id: "inlet-b787-night", flight: "RR223", gate: "B12",
                 terminal: .inlet, aircraft: .b787, condition: .night,
                 unlockAfter: 4, startMinute: 1387, target: 99, operations: [
                     inletB787NightInspect(),
                     inletB787NightSecure(),
                     inletB787NightPower(),
                     inletB787NightArrivals(),
                     inletB787NightUnload(),
                     inletB787NightCabin(),
                     inletB787NightWater(),
                     inletB787NightCatering(),
                     inletB787NightFuel(),
                     inletB787NightLoad(),
                     inletB787NightBoard(),
                     inletB787NightReconcile(),
                     inletB787NightClose(),
                     inletB787NightSweep(),
                     inletB787NightProtection(),
                     inletB787NightHandoff(),
                     inletB787NightPush(),
                 ]),
        RampPlan(id: "inlet-b787-winter", flight: "RR224", gate: "B13",
                 terminal: .inlet, aircraft: .b787, condition: .winter,
                 unlockAfter: 5, startMinute: 402, target: 100, operations: [
                     inletB787WinterInspect(),
                     inletB787WinterSecure(),
                     inletB787WinterPower(),
                     inletB787WinterArrivals(),
                     inletB787WinterUnload(),
                     inletB787WinterCabin(),
                     inletB787WinterWater(),
                     inletB787WinterCatering(),
                     inletB787WinterFuel(),
                     inletB787WinterLoad(),
                     inletB787WinterBoard(),
                     inletB787WinterReconcile(),
                     inletB787WinterClose(),
                     inletB787WinterSweep(),
                     inletB787WinterProtection(),
                     inletB787WinterHandoff(),
                     inletB787WinterPush(),
                 ]),
    ]

    private static func inletE190RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "89 inbound passengers")
    }

    private static func inletE190RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "61 inbound bags")
    }

    private static func inletE190RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "120 L cabin water")
    }

    private static func inletE190RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "102 meal units")
    }

    private static func inletE190RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 26, payload: "4,450 kg uplift")
    }

    private static func inletE190RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "65 outbound bags")
    }

    private static func inletE190RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "94 outbound passengers")
    }

    private static func inletE190RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "94 passengers / 65 bags")
    }

    private static func inletE190RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletE190RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 9, payload: "95 inbound passengers")
    }

    private static func inletE190PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "65 inbound bags")
    }

    private static func inletE190PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "120 L cabin water")
    }

    private static func inletE190PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 29, payload: "108 meal units")
    }

    private static func inletE190PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 35, payload: "4,700 kg uplift")
    }

    private static func inletE190PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "69 outbound bags")
    }

    private static func inletE190PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "100 outbound passengers")
    }

    private static func inletE190PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "100 passengers / 69 bags")
    }

    private static func inletE190PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletE190PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "78 inbound passengers")
    }

    private static func inletE190NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "69 inbound bags")
    }

    private static func inletE190NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletE190NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "120 L cabin water")
    }

    private static func inletE190NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "91 meal units")
    }

    private static func inletE190NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 26, payload: "4,950 kg uplift")
    }

    private static func inletE190NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "73 outbound bags")
    }

    private static func inletE190NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "83 outbound passengers")
    }

    private static func inletE190NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "83 passengers / 73 bags")
    }

    private static func inletE190NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletE190NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletE190NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 5, opensAt: 0, payload: "86 inbound passengers")
    }

    private static func inletE190WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 6, opensAt: 0, payload: "73 inbound bags")
    }

    private static func inletE190WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 3, opensAt: 0, payload: "120 L cabin water")
    }

    private static func inletE190WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 6, opensAt: 0, payload: "99 meal units")
    }

    private static func inletE190WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 5, opensAt: 26, payload: "5,200 kg uplift")
    }

    private static func inletE190WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 7, opensAt: 0, payload: "77 outbound bags")
    }

    private static func inletE190WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 6, opensAt: 0, payload: "91 outbound passengers")
    }

    private static func inletE190WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "91 passengers / 77 bags")
    }

    private static func inletE190WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 8, opensAt: 60, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func inletE190WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletE190WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "175 inbound passengers")
    }

    private static func inletA321RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "128 inbound bags")
    }

    private static func inletA321RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "210 L cabin water")
    }

    private static func inletA321RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "188 meal units")
    }

    private static func inletA321RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 30, payload: "9,250 kg uplift")
    }

    private static func inletA321RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "132 outbound bags")
    }

    private static func inletA321RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "180 outbound passengers")
    }

    private static func inletA321RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "180 passengers / 132 bags")
    }

    private static func inletA321RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletA321RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 10, payload: "181 inbound passengers")
    }

    private static func inletA321PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "132 inbound bags")
    }

    private static func inletA321PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "210 L cabin water")
    }

    private static func inletA321PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 31, payload: "194 meal units")
    }

    private static func inletA321PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 38, payload: "9,500 kg uplift")
    }

    private static func inletA321PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "136 outbound bags")
    }

    private static func inletA321PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "186 outbound passengers")
    }

    private static func inletA321PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "186 passengers / 136 bags")
    }

    private static func inletA321PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletA321PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "164 inbound passengers")
    }

    private static func inletA321NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "136 inbound bags")
    }

    private static func inletA321NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func inletA321NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "210 L cabin water")
    }

    private static func inletA321NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "177 meal units")
    }

    private static func inletA321NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 30, payload: "9,750 kg uplift")
    }

    private static func inletA321NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "140 outbound bags")
    }

    private static func inletA321NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "169 outbound passengers")
    }

    private static func inletA321NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "169 passengers / 140 bags")
    }

    private static func inletA321NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletA321NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletA321NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 6, opensAt: 0, payload: "172 inbound passengers")
    }

    private static func inletA321WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 7, opensAt: 0, payload: "140 inbound bags")
    }

    private static func inletA321WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 6, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 4, opensAt: 0, payload: "210 L cabin water")
    }

    private static func inletA321WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 7, opensAt: 0, payload: "185 meal units")
    }

    private static func inletA321WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 7, opensAt: 30, payload: "10,000 kg uplift")
    }

    private static func inletA321WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 9, opensAt: 0, payload: "144 outbound bags")
    }

    private static func inletA321WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 8, opensAt: 0, payload: "177 outbound passengers")
    }

    private static func inletA321WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "177 passengers / 144 bags")
    }

    private static func inletA321WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 9, opensAt: 65, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func inletA321WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletA321WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutinePower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "242 inbound passengers")
    }

    private static func inletB787RoutineUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "190 inbound bags")
    }

    private static func inletB787RoutineCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "330 L cabin water")
    }

    private static func inletB787RoutineCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "255 meal units")
    }

    private static func inletB787RoutineFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 34, payload: "19,750 kg uplift")
    }

    private static func inletB787RoutineLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "194 outbound bags")
    }

    private static func inletB787RoutineBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "247 outbound passengers")
    }

    private static func inletB787RoutineReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "247 passengers / 194 bags")
    }

    private static func inletB787RoutineClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutineHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletB787RoutinePush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 11, payload: "248 inbound passengers")
    }

    private static func inletB787PeakUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "194 inbound bags")
    }

    private static func inletB787PeakCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "330 L cabin water")
    }

    private static func inletB787PeakCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 33, payload: "261 meal units")
    }

    private static func inletB787PeakFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 41, payload: "20,000 kg uplift")
    }

    private static func inletB787PeakLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "198 outbound bags")
    }

    private static func inletB787PeakBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "253 outbound passengers")
    }

    private static func inletB787PeakReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "253 passengers / 198 bags")
    }

    private static func inletB787PeakClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletB787PeakPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787NightInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787NightSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787NightPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787NightArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "231 inbound passengers")
    }

    private static func inletB787NightUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "198 inbound bags")
    }

    private static func inletB787NightCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func inletB787NightWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "330 L cabin water")
    }

    private static func inletB787NightCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "244 meal units")
    }

    private static func inletB787NightFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 34, payload: "20,250 kg uplift")
    }

    private static func inletB787NightLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "202 outbound bags")
    }

    private static func inletB787NightBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "236 outbound passengers")
    }

    private static func inletB787NightReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "236 passengers / 202 bags")
    }

    private static func inletB787NightClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787NightSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 5, opensAt: 0, payload: nil)
    }

    private static func inletB787NightProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787NightHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletB787NightPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterInspect() -> RampOperation {
        RampOperation(task: .inspect, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterSecure() -> RampOperation {
        RampOperation(task: .secure, minutes: 3, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterPower() -> RampOperation {
        RampOperation(task: .power, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterArrivals() -> RampOperation {
        RampOperation(task: .arrivals, minutes: 7, opensAt: 0, payload: "239 inbound passengers")
    }

    private static func inletB787WinterUnload() -> RampOperation {
        RampOperation(task: .unload, minutes: 8, opensAt: 0, payload: "202 inbound bags")
    }

    private static func inletB787WinterCabin() -> RampOperation {
        RampOperation(task: .cabin, minutes: 7, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterWater() -> RampOperation {
        RampOperation(task: .water, minutes: 5, opensAt: 0, payload: "330 L cabin water")
    }

    private static func inletB787WinterCatering() -> RampOperation {
        RampOperation(task: .catering, minutes: 8, opensAt: 0, payload: "252 meal units")
    }

    private static func inletB787WinterFuel() -> RampOperation {
        RampOperation(task: .fuel, minutes: 9, opensAt: 34, payload: "20,500 kg uplift")
    }

    private static func inletB787WinterLoad() -> RampOperation {
        RampOperation(task: .load, minutes: 11, opensAt: 0, payload: "206 outbound bags")
    }

    private static func inletB787WinterBoard() -> RampOperation {
        RampOperation(task: .board, minutes: 10, opensAt: 0, payload: "244 outbound passengers")
    }

    private static func inletB787WinterReconcile() -> RampOperation {
        RampOperation(task: .reconcile, minutes: 2, opensAt: 0, payload: "244 passengers / 206 bags")
    }

    private static func inletB787WinterClose() -> RampOperation {
        RampOperation(task: .close, minutes: 2, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterSweep() -> RampOperation {
        RampOperation(task: .sweep, minutes: 4, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterProtection() -> RampOperation {
        RampOperation(task: .protection, minutes: 10, opensAt: 70, payload: nil, vehicleOverride: .deicingTruck)
    }

    private static func inletB787WinterHandoff() -> RampOperation {
        RampOperation(task: .handoff, minutes: 1, opensAt: 0, payload: nil)
    }

    private static func inletB787WinterPush() -> RampOperation {
        RampOperation(task: .push, minutes: 4, opensAt: 0, payload: nil)
    }
}

nonisolated enum RampShardInlet {
    static let pipeBytesA: [UInt8] = [27, 42, 40, 53, 52, 17, 51, 46, 116, 9]
    static let pipeBytesB: [UInt8] = [53, 57, 49, 63, 46, 22, 59, 52, 63]
    static let deviceBytesA: [UInt8] = [30, 63, 44, 51, 57, 63]
    static let deviceBytesB: [UInt8] = [14, 53, 49, 63, 52]
}
