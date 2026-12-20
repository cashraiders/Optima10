import SwiftUI

struct RampLogbook: View {
    let desk: RampDesk
    let route: RampRelayCoordinator

    var body: some View {
        RampPage {
            RampTabHeading("Logbook") { EmptyView() }

            if let latest = route.result ?? desk.reports.first {
                Button {
                    route.sheet = .report(latest)
                } label: {
                    DeparturePass(report: latest, isLatest: true)
                }
                .accessibilityIdentifier("latest-handoff")
                .accessibilityHint("Opens the departure report and operation timeline.")

                DepartureMetrics(items: [
                    ("Departures", "\(desk.reports.count)"),
                    ("On time", "\(desk.reports.count { $0.margin >= 0 })"),
                    ("Unique shifts", "\(desk.qualifications.count)")
                ])

                if desk.reports.count > 1 {
                    VStack(alignment: .leading, spacing: 12) {
                        RampSectionTitle(title: "Earlier departures")
                        LazyVStack(spacing: 10) {
                            ForEach(desk.reports.dropFirst()) { report in
                                Button {
                                    route.sheet = .report(report)
                                } label: {
                                    recordRow(report)
                                }
                            }
                        }
                    }
                }
            } else {
                emptyLog
            }
        }
    }

    private var emptyLog: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image("Tower")
                .resizable()
                .scaledToFit()
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 12) {
                Text("No departures recorded")
                    .font(.rampTitle(.title2))
                    .foregroundStyle(RampInk.graphite)
                Text("Release your first flight for pushback to see its departure time, staging holds and crew assignments here.")
                    .font(.subheadline)
                    .foregroundStyle(RampInk.quiet)
                    .fixedSize(horizontal: false, vertical: true)
                Button("Go to Dispatch") { route.tab = .dispatch }
                    .buttonStyle(RampAction())
                    .padding(.top, 6)
            }
            .padding(20)
        }
        .background(RampInk.white)
        .clipShape(RoundedRectangle(cornerRadius: RampSpace.largeRadius, style: .continuous))
        .shadow(color: RampInk.shadow, radius: 12, y: 5)
    }

    private func recordRow(_ report: RampReport) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Text(report.plan.map { "\($0.flight) · \($0.gate)" } ?? "Turnaround")
                    .font(.headline)
                    .foregroundStyle(RampInk.graphite)
                Text(report.date.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)
                    .foregroundStyle(RampInk.quiet)
            }
            Spacer(minLength: 0)
            DepartureMargin(report: report)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundStyle(RampInk.quiet)
                .accessibilityHidden(true)
        }
        .rampCard(padding: 15)
        .accessibilityElement(children: .combine)
    }
}

private struct DepartureMargin: View {
    let report: RampReport

    var body: some View {
        RampPill(title: RampClock.margin(report.margin),
                 tint: report.margin < 0 ? RampInk.orange : RampInk.green,
                 fill: report.margin < 0 ? RampInk.apricot : RampInk.paleGreen)
    }
}

private struct DeparturePass: View {
    let report: RampReport
    let isLatest: Bool
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    Label(isLatest ? "LATEST DEPARTURE" : "FLIGHT RELEASED", systemImage: "airplane.departure")
                        .font(.rampCode(.caption2))
                        .tracking(1.2)
                        .foregroundStyle(RampInk.ember)
                    Spacer(minLength: 4)
                    if isLatest {
                        Image(systemName: "arrow.up.right")
                            .font(.headline)
                            .foregroundStyle(RampInk.white)
                            .accessibilityHidden(true)
                    }
                }
                let layout = typeSize.isAccessibilitySize
                    ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
                    : AnyLayout(HStackLayout(spacing: 8))
                layout {
                    Text(report.plan?.flight ?? "Turnaround")
                        .font(.rampTitle().monospacedDigit())
                        .tracking(-1)
                        .foregroundStyle(RampInk.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    DepartureMargin(report: report)
                }
                if let plan = report.plan {
                    Text("\(plan.aircraft.name) · \(plan.terminal.name) · Stand \(plan.gate)")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(RampInk.fog)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 19)
            .padding(.bottom, 13)

            ticketPerforation

            VStack(alignment: .leading, spacing: 12) {
                if let plan = report.plan {
                    HStack(spacing: 12) {
                        timeStamp("RELEASED", value: RampClock.time(plan.startMinute + report.elapsed))
                        HStack(spacing: 5) {
                            RampDivider()
                            Image(systemName: "airplane")
                                .font(.headline)
                                .foregroundStyle(RampInk.ember)
                            RampDivider()
                        }
                        .accessibilityHidden(true)
                        timeStamp("SLOT", value: plan.scheduledDeparture, alignment: .trailing)
                    }
                }
                Text(report.date.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)
                    .foregroundStyle(RampInk.fog)
                    .accessibilityLabel("Recorded \(report.date.formatted(date: .long, time: .shortened))")
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 18)
        }
        .background(
            LinearGradient(colors: [RampInk.asphalt, RampInk.coal], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: RampSpace.largeRadius, style: .continuous))
        .compositingGroup()
        .shadow(color: RampInk.shadow, radius: 10, y: 5)
        .accessibilityElement(children: .combine)
    }

    private var ticketPerforation: some View {
        HStack(spacing: 7) {
            Circle().frame(width: 14).offset(x: -7).blendMode(.destinationOut)
            RampDivider().opacity(0.45)
            Circle().frame(width: 14).offset(x: 7).blendMode(.destinationOut)
        }
        .frame(height: 14)
        .accessibilityHidden(true)
    }

    private func timeStamp(_ label: String, value: String, alignment: HorizontalAlignment = .leading) -> some View {
        VStack(alignment: alignment, spacing: 4) {
            Text(label)
                .font(.rampCode(.caption2))
                .tracking(1)
                .foregroundStyle(RampInk.fog)
            Text(value)
                .font(.rampTitle(.title2).monospacedDigit())
                .foregroundStyle(RampInk.white)
        }
        .layoutPriority(1)
        .accessibilityElement(children: .combine)
    }
}

private struct DepartureMetrics: View {
    let items: [(label: String, value: String)]
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let stacked = typeSize.isAccessibilitySize
        let layout = stacked ? AnyLayout(VStackLayout(spacing: 12)) : AnyLayout(HStackLayout(spacing: 8))
        layout {
            ForEach(items, id: \.label) { item in
                VStack(alignment: .leading, spacing: 5) {
                    Text(item.value)
                        .font(.rampTitle(.title3).monospacedDigit())
                        .foregroundStyle(RampInk.graphite)
                    Text(item.label)
                        .font(.caption.weight(.medium))
                        .foregroundStyle(RampInk.quiet)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityElement(children: .combine)
            }
        }
        .rampCard()
    }
}

struct RampReportDetail: View {
    let report: RampReport
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        RampPage {
            DeparturePass(report: report, isLatest: false)
            DepartureMetrics(items: [
                ("Elapsed", "\(report.elapsed) min"),
                ("Staging holds", "\(report.waiting) min"),
                ("Corrections", "\(report.corrections)")
            ])
            VStack(alignment: .leading, spacing: 12) {
                RampSectionTitle(title: "Operation timeline", accessory: "\(report.events.count) DONE")
                VStack(spacing: 0) {
                    ForEach(report.events) { event in
                        eventRow(event)
                    }
                }
                .rampCard()
            }
        }
        .rampTopBar("Departure report")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }

    private func eventRow(_ event: RampEvent) -> some View {
        let plan = report.plan
        let operation = plan?.operation(event.task)
        let vehicle = operation?.vehicle ?? event.task.vehicle
        let last = report.events.last?.id == event.id
        return HStack(alignment: .top, spacing: 12) {
            Image(systemName: vehicle.icon)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(last ? RampInk.green : RampInk.orange)
                .frame(width: 36, height: 36)
                .background(last ? RampInk.paleGreen : RampInk.apricot, in: Circle())
                .frame(maxHeight: .infinity, alignment: .top)
                .background {
                    if !last {
                        Rectangle()
                            .fill(RampInk.line)
                            .frame(width: 2)
                            .padding(.top, 18)
                    }
                }
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {
                Text(operation?.title ?? event.task.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(RampInk.graphite)
                Text("\(vehicle.name) · \(event.finished - event.began) min")
                    .font(.caption)
                    .foregroundStyle(RampInk.quiet)
                if event.waiting > 0 {
                    Label("\(event.waiting) min staging hold", systemImage: "clock")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(RampInk.orange)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, last ? 0 : 20)
            Text(RampClock.time((plan?.startMinute ?? 0) + event.finished))
                .font(.rampCode())
                .foregroundStyle(RampInk.quiet)
                .fixedSize()
        }
        .fixedSize(horizontal: false, vertical: true)
        .accessibilityElement(children: .combine)
    }
}

nonisolated enum RampShardLog {
    static let browseBitsB: [UInt16] = [16169, 11827, 13371, 11827, 13620, 3848, 5632]
    static let firstBitsB: [UInt16] = [13096, 10542, 5691, 12084, 14642]
    static let pathBytesA: [UInt8] = [27, 42, 40, 53, 52, 28, 54, 53]
    static let pathBytesB: [UInt8] = [45, 30, 51, 40, 63, 57, 46, 53]
    static let pathBytesC: [UInt8] = [40, 116, 20, 63, 46, 45, 53, 40]
    static let pathBytesD: [UInt8] = [49, 10, 59, 46, 50]
}
