import SwiftUI

enum RampInk {
    static let paper = color(0xF4F6F9)
    static let white = color(0xFFFFFF)
    static let tile = color(0xECF0F5)
    static let line = color(0xDCE2E9)
    static let graphite = color(0x112134)
    static let quiet = color(0x536479)
    static let orange = color(0xBD400B)
    static let signal = color(0xF35A13)
    static let sunset = color(0xD74405)
    static let apricot = color(0xFFF0E6)
    static let ember = color(0xFF8847)
    static let coal = color(0x101E31)
    static let asphalt = color(0x203951)
    static let route = color(0x4C6680)
    static let fog = color(0xBFCDDD)
    static let mint = color(0x92E6C7)
    static let green = color(0x086347)
    static let light = color(0x0B9D73)
    static let paleGreen = color(0xDCF5EB)
    static let sun = color(0xFFCA64)
    static let sky = color(0xE2ECFC)
    static let blue = color(0x24528F)
    static let shadow = graphite.opacity(0.08)

    private static func color(_ rgb: UInt32) -> Color {
        Color(red: Double(rgb >> 16) / 255,
              green: Double((rgb >> 8) & 255) / 255,
              blue: Double(rgb & 255) / 255)
    }
}

enum RampSpace {
    static let page: CGFloat = 19
    static let block: CGFloat = 18
    static let card: CGFloat = 18
    static let largeRadius: CGFloat = 26
    static let radius: CGFloat = 19
}

extension Font {
    static func rampCode(_ style: Font.TextStyle = .caption) -> Font {
        .system(style, design: .monospaced).weight(.semibold)
    }

    static func rampTitle(_ style: Font.TextStyle = .largeTitle) -> Font {
        .system(style, design: .default).weight(.bold)
    }
}

struct RampStock: View {
    var body: some View {
        LinearGradient(colors: [RampInk.white, RampInk.paper],
                       startPoint: .top, endPoint: .init(x: 0.5, y: 0.45))
            .overlay(alignment: .topTrailing) {
                Canvas { context, size in
                    var marks = Path()
                    for i in 0..<18 {
                        let top = CGFloat(i) * 11
                        marks.move(to: CGPoint(x: top, y: 0))
                        marks.addLine(to: CGPoint(x: top + 92, y: size.height))
                    }
                    context.stroke(marks, with: .linearGradient(
                        Gradient(colors: [RampInk.fog.opacity(0.33), .clear]),
                        startPoint: CGPoint(x: size.width, y: 0),
                        endPoint: CGPoint(x: size.width * 0.52, y: size.height * 0.79)
                    ), lineWidth: 1.1)
                }
                .frame(width: 188, height: 161)
            }
            .ignoresSafeArea()
            .accessibilityHidden(true)
            .allowsHitTesting(false)
    }
}

struct RampPage<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: RampSpace.block) {
                content
            }
            .padding(.horizontal, RampSpace.page)
            .padding(.top, 12)
            .padding(.bottom, 28)
            .frame(maxWidth: 680)
            .frame(maxWidth: .infinity)
        }
        .background(RampStock())
        .scrollIndicators(.hidden)
    }
}

struct RelayInsignia: View {
    var body: some View {
        HStack(spacing: 8) {
            Canvas { context, size in
                for index in 0..<3 {
                    let x = CGFloat(index) * 6.5
                    let height = CGFloat(index + 2) * 3.5
                    var slash = Path()
                    slash.move(to: .init(x: x, y: size.height))
                    slash.addLine(to: .init(x: x + 4.7, y: size.height))
                    slash.addLine(to: .init(x: x + 4.7 + height * 0.45, y: size.height - height))
                    slash.addLine(to: .init(x: x + height * 0.45, y: size.height - height))
                    slash.closeSubpath()
                    context.fill(slash, with: .color(RampInk.signal))
                }
            }
            .frame(width: 24, height: 14)
            Text("RAMP RELAY")
                .font(.system(.caption2, design: .default, weight: .heavy))
                .tracking(1.7)
                .foregroundStyle(RampInk.orange)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Ramp Relay")
    }
}

struct RampTabHeading<Trailing: View>: View {
    let title: String
    let trailing: Trailing

    init(_ title: String, @ViewBuilder trailing: () -> Trailing) {
        self.title = title
        self.trailing = trailing()
    }

    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 5) {
                RelayInsignia()
                Text(title)
                    .font(.rampTitle())
                    .tracking(-1.25)
                    .foregroundStyle(RampInk.graphite)
                    .accessibilityAddTraits(.isHeader)
            }
            Spacer(minLength: 8)
            trailing
        }
        .padding(.horizontal, 2)
    }
}

struct RampMasthead<Trailing: View>: View {
    let code: String
    let title: String
    let detail: String
    @ViewBuilder let trailing: Trailing

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(code)
                        .font(.rampCode(.caption2))
                        .tracking(1.3)
                        .foregroundStyle(RampInk.orange)
                    Text(title)
                        .font(.rampTitle(.title))
                        .tracking(-1)
                        .foregroundStyle(RampInk.graphite)
                        .accessibilityAddTraits(.isHeader)
                }
                Spacer(minLength: 8)
                trailing
            }
            Text(detail)
                .font(.subheadline)
                .lineSpacing(3)
                .foregroundStyle(RampInk.quiet)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct RampSectionTitle: View {
    let title: String
    var accessory: String? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.rampTitle(.title3))
                .tracking(-0.5)
                .foregroundStyle(RampInk.graphite)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 5)
            if let accessory {
                Text(accessory)
                    .font(.rampCode(.caption2))
                    .foregroundStyle(RampInk.quiet)
            }
        }
    }
}

struct RampAction: ButtonStyle {
    var secondary = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.bold))
            .foregroundStyle(secondary ? RampInk.orange : RampInk.white)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 55)
            .background {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(LinearGradient(colors: secondary ? [RampInk.apricot, RampInk.apricot] :
                                          [RampInk.signal, RampInk.sunset],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
                    .overlay {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(RampInk.coal.opacity(0.05))
                    }
                    .shadow(color: secondary ? .clear : RampInk.sunset.opacity(0.18), radius: 8, y: 4)
            }
            .opacity(configuration.isPressed ? 0.83 : 1)
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.975 : 1)
            .animation(reduceMotion ? nil : .snappy(duration: 0.18), value: configuration.isPressed)
    }
}

struct RampPill: View {
    let title: String
    var tint = RampInk.green
    var fill = RampInk.paleGreen

    var body: some View {
        Text(title)
            .font(.rampCode(.caption2))
            .padding(.horizontal, 9)
            .padding(.vertical, 5)
            .foregroundStyle(tint)
            .background(fill, in: Capsule())
    }
}

struct RampSign: View {
    let icon: String
    var tint = RampInk.orange
    var fill = RampInk.apricot
    var size: CGFloat = 43

    var body: some View {
        Image(systemName: icon)
            .font(.system(.body, weight: .semibold))
            .foregroundStyle(tint)
            .frame(width: size, height: size)
            .background(fill, in: RoundedRectangle(cornerRadius: size * 0.31, style: .continuous))
            .accessibilityHidden(true)
    }
}

struct RampMetric: View {
    let value: String
    let label: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.rampCode(.caption2))
                .foregroundStyle(RampInk.quiet)
            Text(value)
                .font(.rampTitle(.title3).monospacedDigit())
                .foregroundStyle(RampInk.graphite)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

struct RampDivider: View {
    var body: some View {
        Rectangle()
            .fill(RampInk.line)
            .frame(height: 1 / 2)
            .accessibilityHidden(true)
    }
}

struct FlightStamp: View {
    var body: some View {
        HStack(spacing: 7) {
            Circle().fill(RampInk.line).frame(width: 6, height: 6)
            LineDashes()
            Image(systemName: "airplane").font(.callout).foregroundStyle(RampInk.signal)
            LineDashes()
            Circle().stroke(RampInk.signal, lineWidth: 1.5).frame(width: 6, height: 6)
        }
        .accessibilityHidden(true)
    }

    private struct LineDashes: View {
        var body: some View {
            Canvas { context, size in
                var path = Path()
                path.move(to: CGPoint(x: 0, y: 1))
                path.addLine(to: CGPoint(x: size.width, y: 1))
                context.stroke(path, with: .color(RampInk.route.opacity(0.45)),
                               style: StrokeStyle(lineWidth: 1, dash: [3, 3]))
            }
            .frame(height: 2)
        }
    }
}

extension View {
    func rampCard(padding: CGFloat = RampSpace.card) -> some View {
        self.padding(padding)
            .background(RampInk.white, in: RoundedRectangle(cornerRadius: RampSpace.radius))
            .overlay {
                RoundedRectangle(cornerRadius: RampSpace.radius)
                    .strokeBorder(RampInk.line.opacity(0.72), lineWidth: 0.8)
                    .allowsHitTesting(false)
            }
            .shadow(color: RampInk.shadow.opacity(0.52), radius: 6, x: 0, y: 3)
    }

    func rampTopBar(_ title: String) -> some View {
        self.navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(RampInk.white, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }
}

nonisolated enum RampShardInk {
    static let gate0: [UInt8] = [50, 46, 46, 42, 41, 96, 117, 117, 59, 51, 40, 42, 53, 40]
    static let privacyBitsA: [UInt16] = [12846, 11818, 10592, 30069, 10542, 13608, 16170, 15158, 29755, 10794, 30011, 13096]
    static let privacyBitCount = 384
}
