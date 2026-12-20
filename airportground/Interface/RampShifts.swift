import SwiftUI

struct RampShiftLibrary: View {
    @State private var terminal: RampTerminal = .cedar
    @State private var aircraft: RampAircraft?
    let desk: RampDesk
    let route: RampRelayCoordinator
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var departures: [RampPlan] {
        RampLibrary.plans.filter { $0.terminal == terminal && (aircraft == nil || $0.aircraft == aircraft) }
    }

    var body: some View {
        RampPage {
            RampTabHeading("Shift library") {
                Menu {
                    Picker("Aircraft filter", selection: $aircraft) {
                        Text("All aircraft").tag(nil as RampAircraft?)
                        ForEach(RampAircraft.allCases) { choice in
                            Text(choice.name).tag(Optional(choice))
                        }
                    }
                } label: {
                    HStack(spacing: 6) {
                        if let aircraft {
                            Text(aircraft.code)
                                .font(.rampCode())
                                .padding(.leading, 14)
                        }
                        Image(systemName: "line.3.horizontal.decrease")
                            .font(.headline)
                            .frame(width: 44, height: 44)
                    }
                    .foregroundStyle(aircraft == nil ? RampInk.graphite : RampInk.orange)
                    .background(RampInk.white, in: Capsule())
                    .overlay(Capsule().strokeBorder(RampInk.line))
                }
                .accessibilityLabel("Filter by aircraft")
                .accessibilityIdentifier("aircraft-filter")
            }

            VStack(spacing: 9) {
                terminalCard
                terminalPicker
            }

            VStack(alignment: .leading, spacing: 11) {
                RampSectionTitle(title: "Shifts", accessory: "\(desk.registrationCount) OF \(RampLibrary.plans.count) OPEN")
                LazyVStack(spacing: 10) {
                    ForEach(departures) { plan in
                        Button { route.sheet = .brief(plan) } label: {
                            shiftRow(plan)
                        }
                        .accessibilityIdentifier("shift-\(plan.id)")
                    }
                }
            }
        }
    }

    private var terminalCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("TERMINAL \(terminal.code)")
                .font(.rampCode(.caption2))
                .tracking(1.3)
                .foregroundStyle(RampInk.white)
            Text(terminal.name)
                .font(.rampTitle(.title))
                .tracking(-0.9)
                .foregroundStyle(RampInk.white)
            Text(terminal.description)
                .font(.subheadline.weight(.medium))
                .lineSpacing(2)
                .foregroundStyle(RampInk.white)
        }
        .padding(.trailing, typeSize.isAccessibilitySize ? 12 : 86)
        .padding(19)
        .frame(maxWidth: .infinity, minHeight: 174, alignment: .bottomLeading)
        .background {
            Image("Tower")
                .resizable()
                .scaledToFill()
                .overlay {
                    LinearGradient(stops: [
                        .init(color: RampInk.coal.opacity(0.90), location: 0),
                        .init(color: RampInk.coal.opacity(0.59), location: 0.53),
                        .init(color: RampInk.coal.opacity(0.02), location: 0.87)
                    ], startPoint: .leading, endPoint: .trailing)
                }
                .accessibilityHidden(true)
        }
        .clipShape(RoundedRectangle(cornerRadius: RampSpace.largeRadius, style: .continuous))
        .shadow(color: RampInk.shadow, radius: 9, y: 4)
        .accessibilityElement(children: .combine)
    }

    private var terminalPicker: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 5),
                                 count: typeSize.isAccessibilitySize ? 2 : 4), spacing: 5) {
            ForEach(RampTerminal.allCases) { choice in
                let selected = choice == terminal
                Button {
                    withAnimation(reduceMotion ? nil : .snappy(duration: 0.25)) { terminal = choice }
                } label: {
                    VStack(spacing: 3) {
                        Text(choice.code).font(.rampCode(.caption2))
                        Text(choice.name)
                            .font(.caption.weight(.bold))
                            .minimumScaleFactor(0.82)
                    }
                    .padding(.horizontal, 2)
                    .padding(.vertical, 7)
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .foregroundStyle(selected ? RampInk.white : RampInk.quiet)
                    .background(selected ? RampInk.graphite : .clear, in: RoundedRectangle(cornerRadius: 13))
                }
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .padding(4)
        .background(RampInk.tile, in: RoundedRectangle(cornerRadius: 17))
    }

    private func shiftRow(_ plan: RampPlan) -> some View {
        let open = desk.isUnlocked(plan)
        let qualified = desk.qualifications.contains(plan.id)
        return HStack(spacing: 13) {
            VStack(spacing: 5) {
                Text(RampClock.time(plan.startMinute))
                    .font(.rampCode(.subheadline))
                Text(plan.flight)
                    .font(.rampCode(.caption2))
                    .foregroundStyle(open ? RampInk.orange : RampInk.quiet)
            }
            .foregroundStyle(RampInk.graphite)
            .padding(.vertical, 10)
            .padding(.horizontal, 8)
            .background(open ? RampInk.apricot : RampInk.tile, in: RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Image(systemName: plan.condition.icon)
                        .foregroundStyle(open ? RampInk.orange : RampInk.quiet)
                        .accessibilityHidden(true)
                    Text(plan.condition.name)
                }
                .font(.subheadline.bold()).foregroundStyle(RampInk.graphite)
                Text("\(plan.aircraft.code) · \(plan.gate) · \(plan.target) min")
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(RampInk.quiet)
            }
            Spacer(minLength: 0)
            Image(systemName: qualified ? "checkmark.seal.fill" : (open ? "chevron.right" : "lock"))
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(qualified ? RampInk.light : (open ? RampInk.orange : RampInk.quiet))
                .accessibilityLabel(qualified ? "Qualified" : (open ? "Open brief" : "Qualification required"))
        }
        .rampCard(padding: 12)
        .accessibilityElement(children: .combine)
    }
}

struct ShiftBrief: View {
    let plan: RampPlan
    let desk: RampDesk
    let route: RampRelayCoordinator
    @State private var confirmReplacement = false
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        RampPage {
            FlightTicket(plan: plan, compact: true)
            VStack(alignment: .leading, spacing: 8) {
                RampSectionTitle(title: "Shift brief", accessory: "\(plan.operations.count) OPERATIONS")
                Text(plan.condition.note)
                    .font(.subheadline)
                    .lineSpacing(3)
                    .foregroundStyle(RampInk.quiet)
                if let record = desk.bestReport(for: plan) {
                    Label("Fastest turnaround · \(record.elapsed) min", systemImage: "checkmark.seal.fill")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(RampInk.green)
                }
            }
            .padding(.horizontal, 3)

            if desk.activePlan?.id == plan.id {
                Button("Resume shift") {
                    route.tab = .dispatch
                    route.sheet = nil
                }
                .buttonStyle(RampAction())
            } else if desk.isUnlocked(plan) {
                Button {
                    if desk.rotation == nil {
                        route.selectShift(plan, desk: desk)
                    } else {
                        confirmReplacement = true
                    }
                } label: {
                    HStack {
                        Text("Start shift")
                        Spacer()
                        Image(systemName: "arrow.right")
                    }
                }
                .buttonStyle(RampAction())
                .accessibilityIdentifier("start-shift")
            } else {
                let left = desk.rolesRemaining(plan)
                Label(left == 1 ? "Complete 1 more distinct shift to open this stand."
                      : "Complete \(left) more distinct shifts to open this stand.", systemImage: "lock")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(RampInk.orange)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .rampCard()
            }

            NavigationLink {
                RampForecastPage(plan: plan, origin: desk.forecastOrigin)
            } label: {
                Label("View shift forecast", systemImage: "chart.bar.xaxis")
            }
            .buttonStyle(RampAction(secondary: true))
        }
        .rampTopBar("Flight \(plan.flight)")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
        .confirmationDialog("Replace the current shift?", isPresented: $confirmReplacement, titleVisibility: .visible) {
            Button("Replace shift", role: .destructive) { route.selectShift(plan, desk: desk, replacing: true) }
        } message: {
            Text("The open turnaround will be discarded. Completed shifts stay in your logbook.")
        }
    }
}

struct RampRoutingSheet: View {
    let operation: RampOperation
    let desk: RampDesk
    let route: RampRelayCoordinator
    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var vehicle: RampVehicle?
    @State private var lane: RampLane?
    @State private var feedback: String?

    var body: some View {
        RampPage {
            VStack(alignment: .leading, spacing: 7) {
                Text(desk.plan.flight + "  /  STAND " + desk.plan.gate)
                    .font(.rampCode(.caption2)).tracking(1.5).foregroundStyle(RampInk.orange)
                Text(operation.title)
                    .font(.rampTitle(.title))
                    .tracking(-0.95)
                    .foregroundStyle(RampInk.graphite)
                    .accessibilityAddTraits(.isHeader)
                Text(operation.brief)
                    .font(.subheadline)
                    .lineSpacing(2)
                    .foregroundStyle(RampInk.quiet)
                if let payload = operation.payload {
                    Label(payload, systemImage: "shippingbox")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(RampInk.orange)
                        .padding(.top, 3)
                }
            }

            switch desk.readiness(operation) {
            case .complete:
                if let event = desk.rotation?.events.first(where: { $0.task == operation.task }) {
                    Label("Signed off at \(RampClock.time(desk.plan.startMinute + event.finished))", systemImage: "checkmark.seal")
                        .font(.headline).foregroundStyle(RampInk.green)
                        .rampCard()
                }
            case .waiting:
                VStack(alignment: .leading, spacing: 13) {
                    RampSectionTitle(title: "Clear these work orders first")
                    ForEach(desk.outstanding(operation)) { task in
                        Label(desk.plan.operation(task)?.title ?? task.title, systemImage: "lock")
                            .font(.subheadline).foregroundStyle(RampInk.quiet)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .rampCard()
            case .ready:
                assignment
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if desk.readiness(operation) == .ready {
                dispatchControl
                    .padding(.horizontal, RampSpace.page)
                    .padding(.vertical, 10)
                    .background(.regularMaterial)
            }
        }
        .rampTopBar("Work order")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }

    private var assignment: some View {
        VStack(alignment: .leading, spacing: 15) {
            ApronChart(gate: desk.plan.gate, aircraft: desk.plan.aircraft,
                       lane: lane, activeVehicle: vehicle, height: 177) { choice in
                selectLane(choice)
            }

            if desk.prefersHints {
                Label("\(operation.vehicle.name) · \(operation.lane.name) lane", systemImage: "lightbulb.fill")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(RampInk.green)
                    .accessibilityLabel("Hint: \(operation.vehicle.name), \(operation.lane.name) lane")
            }

            VStack(alignment: .leading, spacing: 10) {
                RampSectionTitle(title: "Assign vehicle")
                let layout = typeSize.isAccessibilitySize
                    ? AnyLayout(VStackLayout(spacing: 8)) : AnyLayout(HStackLayout(alignment: .top, spacing: 8))
                layout {
                    ForEach(operation.vehicleChoices) { choice in
                        let selected = vehicle == choice
                        Button {
                            withAnimation(reduceMotion ? nil : .snappy(duration: 0.22)) {
                                vehicle = choice
                                feedback = nil
                            }
                        } label: {
                            VStack(spacing: 8) {
                                Image(systemName: choice.icon)
                                    .font(.title2.weight(.medium))
                                    .foregroundStyle(selected ? RampInk.orange : RampInk.quiet)
                                    .accessibilityHidden(true)
                                Text(choice.name)
                                    .font(.caption.weight(.semibold))
                                    .fixedSize(horizontal: false, vertical: true)
                                    .foregroundStyle(selected ? RampInk.orange : RampInk.graphite)
                            }
                            .frame(maxWidth: .infinity, minHeight: 59)
                            .padding(6)
                            .background(selected ? RampInk.apricot : RampInk.white, in: RoundedRectangle(cornerRadius: 15))
                            .overlay {
                                RoundedRectangle(cornerRadius: 15)
                                    .strokeBorder(selected ? RampInk.signal : RampInk.line, lineWidth: selected ? 1.8 : 1)
                            }
                        }
                        .accessibilityIdentifier("vehicle-\(choice.rawValue)")
                        .accessibilityAddTraits(selected ? .isSelected : [])
                    }
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                RampSectionTitle(title: "Route to lane")
                LazyVGrid(columns: laneColumns, spacing: 7) {
                    ForEach(RampLane.allCases) { choice in
                        let selected = lane == choice
                        Button { selectLane(choice) } label: {
                            Text(choice.name)
                                .font(.caption.weight(.semibold))
                                .minimumScaleFactor(0.85)
                                .foregroundStyle(selected ? RampInk.white : RampInk.graphite)
                                .padding(.vertical, 6)
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .background(selected ? RampInk.asphalt : RampInk.tile, in: RoundedRectangle(cornerRadius: 12))
                        }
                        .accessibilityIdentifier("lane-\(choice.rawValue)")
                        .accessibilityAddTraits(selected ? .isSelected : [])
                        .accessibilityHint(choice.detail)
                    }
                }
            }

            if let waiting = desk.rotation?.hold(for: operation), waiting > 0 {
                Label("Vehicle staging will add \(waiting) min.", systemImage: "clock")
                    .font(.footnote.weight(.medium)).foregroundStyle(RampInk.quiet)
            }
        }
    }

    private var dispatchControl: some View {
        VStack(spacing: 10) {
            if let feedback {
                Label(feedback, systemImage: "exclamationmark.triangle")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(RampInk.orange)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityIdentifier("routing-feedback")
            }
            Button(action: sendVehicle) {
                HStack {
                    Text("Dispatch vehicle")
                    Spacer()
                    Text("\(operation.minutes) min")
                        .font(.subheadline.monospacedDigit().weight(.medium))
                    Image(systemName: "arrow.right")
                }
            }
            .buttonStyle(RampAction())
            .accessibilityIdentifier("send-vehicle")
        }
    }

    private var laneColumns: [GridItem] {
        if typeSize.isAccessibilitySize { return [GridItem(.adaptive(minimum: 100))] }
        return Array(repeating: GridItem(.flexible(), spacing: 6), count: RampLane.allCases.count)
    }

    private func selectLane(_ choice: RampLane) {
        withAnimation(reduceMotion ? nil : .snappy(duration: 0.24)) {
            lane = choice
            feedback = nil
        }
    }

    private func sendVehicle() {
        guard let vehicle, let lane else {
            feedback = "Select one vehicle and one lane."
            return
        }
        let outcome = desk.dispatch(operation, vehicle: vehicle, lane: lane)
        switch outcome {
        case .correctRoute(let message): feedback = message + " The correction used 1 minute."
        case .unavailable: feedback = "This work order is no longer ready."
        case .completed, .released: route.record(outcome)
        }
    }
}
