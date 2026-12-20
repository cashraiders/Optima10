import SwiftUI

struct RampForecastSettings: View {
    let desk: RampDesk
    @State private var address = ""
    @State private var status: String?
    @Environment(\.dismiss) private var dismiss
    @FocusState private var editing: Bool

    var body: some View {
        RampPage {
            RampMasthead(code: "RAMP RELAY  /  FORECAST", title: "Forecast service",
                         detail: "Dispatch checks for a forecast when you open a shift. Every shift also works offline.") {
                RampSign(icon: "antenna.radiowaves.left.and.right", size: 48)
            }

            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("Forecast source")
                        .font(.headline)
                        .foregroundStyle(RampInk.graphite)
                    Spacer()
                    RampPill(title: desk.forecastOrigin.isEmpty ? "OFFLINE" : "AUTOMATIC")
                }

                TextField("HTTPS site address", text: $address)
                    .keyboardType(.URL)
                    .textContentType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($editing)
                    .submitLabel(.done)
                    .onSubmit(saveAddress)
                    .padding(12)
                    .background(RampInk.tile, in: RoundedRectangle(cornerRadius: 12))
                    .accessibilityIdentifier("forecast-address")
                Button("Save forecast address", action: saveAddress)
                    .buttonStyle(RampAction())

                if let status {
                    Text(status)
                        .font(.subheadline)
                        .foregroundStyle(RampInk.quiet)
                }
                if desk.forecastOrigin != RampForecastWire.defaultOrigin || address != desk.forecastOrigin {
                    Button("Restore default service") {
                        address = RampForecastWire.defaultOrigin
                        saveAddress()
                    }
                    .frame(maxWidth: .infinity, minHeight: 44)
                }
                if !desk.forecastOrigin.isEmpty {
                    Button("Use offline forecasts only") {
                        editing = false
                        address = ""
                        desk.forecastOrigin = ""
                        status = "Forecast requests are off."
                    }
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .accessibilityIdentifier("forecast-offline")
                }
            }
            .rampCard()

            Label("Each request contains the shift code. Your logbook and qualifications stay on this iPhone.",
                  systemImage: "lock.shield")
                .font(.subheadline)
                .foregroundStyle(RampInk.quiet)
        }
        .rampTopBar("Forecast settings")
        .onAppear { address = desk.forecastOrigin }
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }

    private func saveAddress() {
        guard let origin = RampForecastWire.origin(from: address) else {
            status = "Enter an HTTPS origin with only the site name."
            return
        }
        editing = false
        address = origin.absoluteString
        desk.forecastOrigin = address
        status = "Forecasts will load from \(origin.host ?? address)."
    }
}

struct RampForecastPage: View {
    let plan: RampPlan
    let origin: String
    @State private var forecasts = RampForecastModel()
    @State private var showBundled = false
    @State private var refreshGeneration = 0

    var body: some View {
        let local = RampForecast(plan: plan)
        let forecast = showBundled ? local : (forecasts.hosted ?? local)
        RampPage {
            RampMasthead(code: plan.flight + "  /  STAND " + plan.gate, title: "Shift forecast",
                         detail: "Plan the turnaround around equipment arrival times.") {
                RampSign(icon: "chart.bar.xaxis", size: 48)
            }

            if forecasts.hosted != nil {
                Picker("Forecast source", selection: $showBundled) {
                    Text("From service").tag(false)
                    Text("On device").tag(true)
                }
                .pickerStyle(.segmented)
            }

            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    RampMetric(value: "\(forecast.serviceMinutes)m", label: "SERVICE")
                    RampMetric(value: "\(forecast.plannedMinutes)m", label: "SLOT")
                    RampMetric(value: "\(forecast.reserveMinutes)m", label: "RESERVE")
                }
                ProgressView(value: Double(min(forecast.serviceMinutes, forecast.plannedMinutes)),
                             total: Double(forecast.plannedMinutes))
                    .tint(RampInk.orange)
                    .accessibilityLabel("Service share of departure window")
                sourceStatus
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(RampInk.quiet)
            }
            .rampCard()

            RampSectionTitle(title: "Earliest dispatch")
            ForEach(forecast.bookedWindows) { window in
                let order = plan.operation(window.task)
                HStack(spacing: 12) {
                    RampSign(icon: (order?.vehicle ?? window.task.vehicle).icon)
                    Text(order?.title ?? window.task.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(RampInk.graphite)
                    Spacer(minLength: 4)
                    Text(RampClock.time(plan.startMinute + window.opensAt))
                        .font(.rampCode()).foregroundStyle(RampInk.orange)
                }
                .rampCard(padding: 12)
            }
            if !origin.isEmpty {
                Button {
                    showBundled = false
                    refreshGeneration += 1
                } label: {
                    Label("Refresh forecast", systemImage: "arrow.clockwise")
                }
                .buttonStyle(RampAction(secondary: true))
                .disabled(forecasts.requesting)
                .accessibilityIdentifier("forecast-refresh")
            }
        }
        .rampTopBar("Forecast")
        .task(id: refreshGeneration) {
            await forecasts.load(plan, origin: origin, refresh: refreshGeneration > 0)
        }
    }

    @ViewBuilder private var sourceStatus: some View {
        if forecasts.requesting {
            HStack(spacing: 8) {
                ProgressView().controlSize(.small)
                Text("Checking forecast service…")
            }
        } else if showBundled || origin.isEmpty {
            Label("On-device forecast", systemImage: "iphone")
        } else if let status = forecasts.status {
            Label(status, systemImage: forecasts.hosted == nil ? "wifi.slash" : "checkmark.circle.fill")
                .accessibilityIdentifier("forecast-source")
        }
    }
}
