import SwiftUI

@Observable
final class RampRelayCoordinator {
    enum Tab: Hashable {
        case dispatch, shifts, logbook, settings
    }

    enum Sheet: Identifiable {
        case brief(RampPlan)
        case operation(RampOperation)
        case report(RampReport)
        case fleet
        case about
        case forecast
        case planForecast(RampPlan)
        case privacy
        case tour

        var id: String {
            switch self {
            case .brief(let plan): "brief-\(plan.id)"
            case .operation(let operation): operation.task.rawValue
            case .report(let report): report.id.uuidString
            case .fleet: "fleet"
            case .about: "about"
            case .forecast: "forecast"
            case .planForecast(let plan): "forecast-\(plan.id)"
            case .privacy: "privacy"
            case .tour: "tour"
            }
        }
    }

    var tab: Tab = .dispatch
    var sheet: Sheet?
    var result: RampReport?
    var dispatchPulse = 0

    func selectShift(_ plan: RampPlan, desk: RampDesk, replacing: Bool = false) {
        guard desk.openShift(plan, replacing: replacing) else { return }
        sheet = nil
        tab = .dispatch
    }

    func record(_ outcome: RampDispatchOutcome) {
        switch outcome {
        case .completed:
            dispatchPulse += 1
            sheet = nil
        case .released(let report):
            dispatchPulse += 1
            result = report
            sheet = nil
            tab = .logbook
        case .correctRoute, .unavailable:
            break
        }
    }
}

struct RampRelayRoot: View {
    @State private var desk = RampDesk()
    @State private var route = RampRelayCoordinator()

    var body: some View {
        @Bindable var route = route
        Group {
            if !desk.didFinishTour {
                RampTour {
                    withAnimation(.easeInOut(duration: 0.22)) { desk.finishTour() }
                }
            } else {
                TabView(selection: $route.tab) {
                    DispatchBoard(desk: desk, route: route)
                        .tabItem { Label("Dispatch", systemImage: "airplane") }
                        .tag(RampRelayCoordinator.Tab.dispatch)
                    RampShiftLibrary(desk: desk, route: route)
                        .tabItem { Label("Shifts", systemImage: "square.grid.2x2") }
                        .tag(RampRelayCoordinator.Tab.shifts)
                    RampLogbook(desk: desk, route: route)
                        .tabItem { Label("Logbook", systemImage: "book.closed") }
                        .tag(RampRelayCoordinator.Tab.logbook)
                    RampSettings(desk: desk, route: route)
                        .tabItem { Label("Settings", systemImage: "gearshape") }
                        .tag(RampRelayCoordinator.Tab.settings)
                }
                .sensoryFeedback(.success, trigger: route.dispatchPulse) { _, _ in desk.hapticsEnabled }
                .sheet(item: $route.sheet) { item in
                    NavigationStack {
                        switch item {
                        case .brief(let plan): ShiftBrief(plan: plan, desk: desk, route: route)
                        case .operation(let operation): RampRoutingSheet(operation: operation, desk: desk, route: route)
                        case .report(let report): RampReportDetail(report: report)
                        case .fleet: RampFleet()
                        case .about: RampAbout()
                        case .forecast: RampForecastSettings(desk: desk)
                        case .planForecast(let plan):
                            RampForecastPage(plan: plan, origin: desk.forecastOrigin)
                                .toolbar {
                                    ToolbarItem(placement: .cancellationAction) {
                                        Button("Close") { route.sheet = nil }
                                    }
                                }
                        case .privacy: RampPrivacy()
                        case .tour: RampTour { route.sheet = nil }
                        }
                    }
                }
            }
        }
        .background(RampInk.paper.ignoresSafeArea())
        .tint(RampInk.orange)
        .preferredColorScheme(.light)
    }
}
