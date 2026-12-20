import SwiftUI

struct DispatchBoard: View {
    let desk: RampDesk
    let route: RampRelayCoordinator
    @State private var forecasts = RampForecastModel()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let plan = desk.plan
        RampPage {
            RampTabHeading("Dispatch") {
                Button { route.sheet = .fleet } label: {
                    Image(systemName: "book.pages")
                        .font(.title3.weight(.medium))
                        .frame(width: 46, height: 46)
                        .foregroundStyle(RampInk.graphite)
                        .background(RampInk.white, in: Circle())
                        .overlay(Circle().strokeBorder(RampInk.line))
                }
                .accessibilityLabel("Fleet reference")
            }

            FlightTicket(plan: plan, rotation: desk.rotation)

            if let next = desk.suggestedOperation {
                Button {
                    route.sheet = .operation(next)
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: next.vehicle.icon)
                            .font(.headline)
                            .accessibilityHidden(true)
                        Text(next.title)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text("\(next.minutes) min")
                            .font(.subheadline.monospacedDigit())
                        Image(systemName: "arrow.right")
                    }
                }
                .buttonStyle(RampAction())
                .accessibilityHint("Route next operation")
                .accessibilityIdentifier("route-next")

                workOrders(after: next)
                forecastRow(plan)
            } else {
                Button {
                    route.sheet = .brief(plan)
                } label: {
                    HStack {
                        Text("Open shift brief")
                        Spacer()
                        Image(systemName: "arrow.right")
                    }
                }
                .buttonStyle(RampAction())
                .accessibilityIdentifier("open-shift-brief")

                VStack(spacing: 0) {
                    forecastRow(plan)
                    RampDivider().padding(.leading, 70)
                    Button { route.tab = .shifts } label: {
                        deskLink("Shift library", detail: "\(desk.registrationCount) of \(RampLibrary.plans.count) shifts open",
                                 icon: "square.grid.2x2.fill", tint: RampInk.orange, background: RampInk.apricot)
                    }
                }
                .rampCard(padding: 0)
            }
        }
        .task(id: plan.id + desk.forecastOrigin) {
            await forecasts.load(plan, origin: desk.forecastOrigin)
        }
    }

    private func forecastRow(_ plan: RampPlan) -> some View {
        let forecast = forecasts.hosted ?? RampForecast(plan: plan)
        let source = forecasts.requesting ? "Checking service" : (forecasts.hosted == nil ? "On device" : "From service")
        return Button {
            route.sheet = .planForecast(plan)
        } label: {
            deskLink("Shift forecast", detail: "\(forecast.serviceMinutes) min of work · \(source)",
                     icon: "chart.bar.xaxis", tint: RampInk.blue, background: RampInk.sky)
        }
        .accessibilityIdentifier("dispatch-forecast")
    }

    private func deskLink(_ title: String, detail: String, icon: String, tint: Color, background: Color) -> some View {
        HStack(spacing: 13) {
            RampSign(icon: icon, tint: tint, fill: background)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline).foregroundStyle(RampInk.graphite)
                Text(detail).font(.subheadline).foregroundStyle(RampInk.quiet)
            }
            Spacer(minLength: 4)
            Image(systemName: "chevron.right").font(.caption.bold()).foregroundStyle(RampInk.quiet)
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }

    private func workOrders(after next: RampOperation) -> some View {
        let queue = desk.operationQueue.filter { $0.task != next.task }
        return VStack(alignment: .leading, spacing: 12) {
            RampSectionTitle(title: "Other work orders", accessory: "\(queue.count) TOTAL")
            LazyVStack(spacing: 9) {
                ForEach(queue) { operation in
                    Button { route.sheet = .operation(operation) } label: {
                        operationRow(operation)
                    }
                    .accessibilityIdentifier("work-\(operation.task.rawValue)")
                }
            }
            .animation(reduceMotion ? nil : .snappy(duration: 0.32), value: desk.rotation?.events.count)
        }
    }

    private func operationRow(_ operation: RampOperation) -> some View {
        let state = desk.readiness(operation)
        let wait = desk.rotation?.hold(for: operation) ?? 0
        return HStack(spacing: 12) {
            RampSign(icon: state == .complete ? "checkmark" : operation.vehicle.icon,
                     tint: state == .waiting ? RampInk.quiet : (state == .ready ? RampInk.orange : RampInk.green),
                     fill: state == .waiting ? RampInk.tile : (state == .ready ? RampInk.apricot : RampInk.paleGreen))
            VStack(alignment: .leading, spacing: 5) {
                Text(operation.title).font(.subheadline.weight(.semibold)).foregroundStyle(RampInk.graphite)
                Text("\(operation.minutes) min · \(operation.lane.name)" +
                     (wait > 0 && state == .ready ? " · \(wait) min hold" : ""))
                    .font(.caption).foregroundStyle(RampInk.quiet)
            }
            Spacer(minLength: 0)
            if state == .ready {
                RampPill(title: "READY")
            } else {
                Image(systemName: state == .waiting ? "lock" : "checkmark.circle.fill")
                    .font(.subheadline)
                    .foregroundStyle(state == .waiting ? RampInk.quiet : RampInk.light)
                    .accessibilityLabel(state.title)
            }
        }
        .rampCard(padding: 13)
        .accessibilityElement(children: .combine)
    }
}

extension RampCondition {
    var artwork: String {
        switch self {
        case .routine, .peak: "Apron"
        case .night: "ApronNight"
        case .winter: "ApronWinter"
        }
    }
}

struct FlightTicket: View {
    let plan: RampPlan
    var rotation: RampRotation?
    var compact = false
    @State private var showMap = false
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var elapsed: Int { rotation?.elapsed ?? 0 }
    private var remaining: Int { plan.target - elapsed }

    var body: some View {
        VStack(spacing: 0) {
            apron
            HStack(alignment: .center, spacing: 10) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(plan.flight)
                        .font(.rampTitle(.title))
                        .tracking(-0.9)
                    Text(plan.aircraft.name)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(RampInk.quiet)
                }
                Spacer(minLength: 4)
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Stand \(plan.gate)")
                        .font(.headline)
                    Text("\(plan.terminal.name) · \(plan.terminal.code)")
                        .font(.subheadline)
                        .foregroundStyle(RampInk.quiet)
                }
                .multilineTextAlignment(.trailing)
            }
            .accessibilityElement(children: .combine)
            .padding(.horizontal, 19)
            .padding(.vertical, rotation == nil ? 15 : 10)

            perforation
            VStack(spacing: 11) {
                if typeSize.isAccessibilitySize {
                    VStack(alignment: .leading, spacing: 12) {
                        timeBlock(clockTitle, value: RampClock.time(plan.startMinute + elapsed))
                        timeBlock("DEPARTURE", value: plan.scheduledDeparture)
                        duration
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    HStack(alignment: .center, spacing: 12) {
                        timeBlock(clockTitle, value: RampClock.time(plan.startMinute + elapsed))
                        VStack(spacing: 3) {
                            duration
                            FlightStamp()
                        }
                        timeBlock("DEPARTURE", value: plan.scheduledDeparture, align: .trailing)
                    }
                }
                if let rotation {
                    progress(rotation)
                }
            }
            .padding(.horizontal, 19)
            .padding(.top, rotation == nil ? 12 : 9)
            .padding(.bottom, rotation == nil ? 18 : 13)
        }
        .foregroundStyle(RampInk.graphite)
        .background(RampInk.white)
        .clipShape(RoundedRectangle(cornerRadius: RampSpace.largeRadius, style: .continuous))
        .compositingGroup()
        .shadow(color: RampInk.shadow, radius: 14, y: 6)
        .shadow(color: RampInk.shadow.opacity(0.5), radius: 2, y: 1)
    }

    private var apron: some View {
        Color.clear
            .aspectRatio(compact || rotation != nil ? 1.66 : 1.52, contentMode: .fit)
            .overlay(alignment: .top) {
                if showMap {
                    GeometryReader { proxy in
                        let last = rotation?.events.last.flatMap { plan.operation($0.task) }
                        ApronChart(gate: plan.gate, aircraft: plan.aircraft, lane: last?.lane,
                                   activeVehicle: last?.vehicle, height: proxy.size.height)
                    }
                    .background(RampInk.coal)
                } else {
                    Image(plan.condition.artwork)
                        .resizable()
                        .scaledToFill()
                        .accessibilityHidden(true)
                }
            }
            .clipped()
            .overlay(alignment: .bottomTrailing) {
                Button {
                    withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.26)) {
                        showMap.toggle()
                    }
                } label: {
                    Image(systemName: showMap ? "photo" : "map")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(RampInk.graphite)
                        .frame(width: 36, height: 36)
                        .background(RampInk.white.opacity(0.95), in: Circle())
                        .frame(width: 46, height: 46)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(showMap ? "Show apron view" : "Show stand map")
                .accessibilityIdentifier("stand-map")
                .padding(7)
            }
            .overlay(alignment: .topLeading) {
                if !showMap {
                    HStack(spacing: 6) {
                        Image(systemName: plan.condition.icon)
                            .foregroundStyle(RampInk.sun)
                        Text(plan.condition.name)
                    }
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(RampInk.white)
                    .padding(.horizontal, 11)
                    .padding(.vertical, 7)
                    .background(RampInk.coal.opacity(0.87), in: Capsule())
                    .padding(14)
                }
            }
            .onChange(of: plan.id) { showMap = false }
    }

    private var perforation: some View {
        HStack(spacing: 0) {
            Circle().frame(width: 16).offset(x: -8).blendMode(.destinationOut)
            Canvas { context, size in
                var line = Path()
                line.move(to: .init(x: 0, y: size.height / 2))
                line.addLine(to: .init(x: size.width, y: size.height / 2))
                context.stroke(line, with: .color(RampInk.fog),
                               style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
            }
            Circle().frame(width: 16).offset(x: 8).blendMode(.destinationOut)
        }
        .frame(height: 8)
        .accessibilityHidden(true)
    }

    private var duration: some View {
        Text(remaining >= 0 ? "\(remaining) min" : "\(-remaining) min late")
            .font(.caption.bold().monospacedDigit())
            .foregroundStyle(RampInk.orange)
            .multilineTextAlignment(.center)
            .accessibilityLabel(remaining >= 0 ? "\(remaining) minutes until departure" : "\(-remaining) minutes late")
    }

    private var clockTitle: String { rotation == nil ? "ON STAND" : "APRON CLOCK" }

    private func timeBlock(_ label: String, value: String, align: HorizontalAlignment = .leading) -> some View {
        VStack(alignment: align, spacing: 4) {
            Text(label)
                .font(.rampCode(.caption2))
                .tracking(0.6)
                .foregroundStyle(RampInk.quiet)
            Text(value)
                .font(.rampTitle(.title2).monospacedDigit())
                .contentTransition(.numericText())
        }
        .layoutPriority(1)
        .accessibilityElement(children: .combine)
    }

    private func progress(_ rotation: RampRotation) -> some View {
        let completed = rotation.events.count
        return VStack(spacing: 9) {
            HStack {
                Text("Turnaround")
                Spacer()
                Text("\(completed) of \(plan.operations.count) complete")
                    .foregroundStyle(RampInk.quiet)
            }
            .font(.caption.weight(.semibold).monospacedDigit())
            HStack(spacing: 4) {
                ForEach(plan.operations.indices, id: \.self) { index in
                    Capsule()
                        .fill(index < completed ? RampInk.light : RampInk.tile)
                        .frame(height: 6)
                }
            }
            .animation(reduceMotion ? nil : .easeInOut(duration: 0.3), value: completed)
        }
        .accessibilityElement(children: .combine)
    }
}

nonisolated enum RampShardBoard {
    static let privacyBitsB: [UInt16] = [10805, 10286, 30525, 10293, 12084, 15991, 14632, 16173, 29994, 10291, 11323, 14627]
}
