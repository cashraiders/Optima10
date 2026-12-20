import StoreKit
import SwiftUI

struct RampSettings: View {
    let desk: RampDesk
    let route: RampRelayCoordinator
    @Environment(\.requestReview) private var requestReview
    @State private var confirmErase = false

    private let externalLink = URL(string: ApronPathForge.privacyURLString())!

    var body: some View {
        @Bindable var desk = desk
        RampPage {
            RampTabHeading("Settings") { EmptyView() }

            VStack(spacing: 0) {
                Toggle(isOn: $desk.prefersHints) {
                    preference("Vehicle & lane hints", icon: "lightbulb")
                }
                .accessibilityIdentifier("routing-hints")
                RampDivider().padding(.leading, 45)
                Toggle(isOn: $desk.hapticsEnabled) {
                    preference("Dispatch haptics", icon: "waveform")
                }
            }
            .tint(RampInk.signal)
            .rampCard(padding: 13)

            VStack(alignment: .leading, spacing: 11) {
                RampSectionTitle(title: "Reference desk")
                VStack(spacing: 0) {
                    setting("Field guide", icon: "map", sheet: .tour)
                    RampDivider().padding(.leading, 43)
                    setting("Fleet reference", icon: "truck.box", sheet: .fleet)
                    RampDivider().padding(.leading, 43)
                    setting("Forecast service", icon: "antenna.radiowaves.left.and.right", sheet: .forecast)
                }
                .rampCard(padding: 12)
            }

            VStack(alignment: .leading, spacing: 11) {
                RampSectionTitle(title: "Support")
                VStack(spacing: 0) {
                    Button { requestReview() } label: {
                        RampSettingRow(title: "Rate App", icon: "star")
                    }
                    RampDivider().padding(.leading, 43)
                    Link(destination: externalLink) {
                        RampSettingRow(title: "Privacy website", icon: "lock.shield", external: true)
                    }
                    RampDivider().padding(.leading, 43)
                    Link(destination: externalLink) {
                        RampSettingRow(title: "Contact", icon: "envelope", external: true)
                    }
                }
                .rampCard(padding: 12)
            }

            Button(role: .destructive) { confirmErase = true } label: {
                Label("Erase training records", systemImage: "trash")
                    .font(.subheadline.weight(.semibold))
                    .frame(minHeight: 44)
            }
            .confirmationDialog("Erase your training records?", isPresented: $confirmErase, titleVisibility: .visible) {
                Button("Erase records", role: .destructive) {
                    desk.eraseHistory()
                    route.result = nil
                }
            } message: {
                Text("This clears the logbook, completed qualifications and the open shift on this iPhone.")
            }
        }
    }

    private func preference(_ title: String, icon: String) -> some View {
        HStack(spacing: 11) {
            RampSign(icon: icon, size: 34)
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(RampInk.graphite)
        }
        .frame(minHeight: 50)
    }

    private func setting(_ title: String, icon: String, sheet: RampRelayCoordinator.Sheet) -> some View {
        Button {
            route.sheet = sheet
        } label: {
            RampSettingRow(title: title, icon: icon)
        }
    }
}

struct RampSettingRow: View {
    let title: String
    let icon: String
    var external = false

    var body: some View {
        HStack(spacing: 11) {
            Image(systemName: icon)
                .font(.body.weight(.medium))
                .foregroundStyle(RampInk.orange)
                .frame(width: 26)
                .accessibilityHidden(true)
            Text(title).font(.subheadline.weight(.semibold)).foregroundStyle(RampInk.graphite)
            Spacer()
            Image(systemName: external ? "arrow.up.right" : "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(RampInk.quiet)
                .accessibilityHidden(true)
        }
        .padding(.horizontal, 4)
        .frame(minHeight: 46)
        .contentShape(Rectangle())
    }
}

struct RampAbout: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        RampPage {
            RampMasthead(code: "RAMP RELAY  /  ABOUT", title: "Ramp Relay",
                         detail: "An apron turnaround trainer for iPhone.") {
                RampSign(icon: "point.topleft.down.to.point.bottomright.curvepath", size: 48)
            }
            VStack(alignment: .leading, spacing: 10) {
                RampSectionTitle(title: "Practice the handoffs")
                Text("Practice coordinating equipment, passengers and loading across four fictional terminals. The schedule and aircraft service figures are modeled for exercises.")
                Text("Use your logbook to compare departure margins, staging holds and routing corrections.")
                Text("For real ground operations, follow your employer’s training and procedures.")
            }
            .font(.subheadline)
            .foregroundStyle(RampInk.quiet)
            .rampCard()

            Image("Tower")
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: RampSpace.radius))
                .accessibilityHidden(true)

            Label("Version \(Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0")", systemImage: "info.circle")
                .font(.rampCode())
                .foregroundStyle(RampInk.orange)
        }
        .rampTopBar("About")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }
}

struct RampFleet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        RampPage {
            RampMasthead(code: "RAMP RELAY  /  REFERENCE", title: "Fleet reference",
                         detail: "The crew and equipment available for turnaround exercises.") {
                RampSign(icon: "truck.box", size: 48)
            }
            Image("BagTrain")
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: RampSpace.radius))
                .accessibilityHidden(true)

            LazyVStack(alignment: .leading, spacing: 9) {
                ForEach(RampVehicle.allCases) { vehicle in
                    HStack(alignment: .top, spacing: 11) {
                        RampSign(icon: vehicle.icon)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(vehicle.name).font(.headline).foregroundStyle(RampInk.graphite)
                            Text(vehicle.role).font(.subheadline).foregroundStyle(RampInk.quiet)
                        }
                        Spacer(minLength: 0)
                    }
                    .rampCard(padding: 11)
                }
            }

            RampSectionTitle(title: "Stand lanes")
            ForEach(RampLane.allCases) { lane in
                HStack(spacing: 10) {
                    RampPill(title: lane.code)
                    Text(lane.name).fontWeight(.semibold)
                    Spacer(minLength: 10)
                    Text(lane.detail).foregroundStyle(RampInk.quiet)
                }
                .font(.caption)
                .foregroundStyle(RampInk.graphite)
                .rampCard(padding: 11)
            }
        }
        .rampTopBar("Fleet")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }
}

struct RampPrivacy: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        RampPage {
            RampMasthead(code: "RAMP RELAY  /  PRIVACY", title: "Privacy policy",
                         detail: "Your training records are stored on this iPhone.") {
                RampSign(icon: "hand.raised", size: 48)
            }

            privacyCard("On-device storage", "Ramp Relay stores shift progress, departure records and preferences on your device. Erase training records in Settings to clear shift progress, records and qualifications.")
            privacyCard("Forecast requests", "Dispatch and Shift forecast automatically request a public shift file over HTTPS from airport.airportgroundcrew.com or your chosen host. The request includes the shift code. Your training records stay on this iPhone. The host can see your network address. Choose Settings → Forecast service → Use offline forecasts only to turn off requests.")
            privacyCard("Data collection", "Ramp Relay has no account, ads, analytics or tracking. The forecast service supplied with the app serves static files without application-level logging or a user database.")
        }
        .rampTopBar("Privacy")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Close") { dismiss() } } }
    }

    private func privacyCard(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            RampSectionTitle(title: title)
            Text(detail).font(.subheadline).foregroundStyle(RampInk.quiet)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .rampCard()
    }
}
