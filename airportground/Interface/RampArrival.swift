import SwiftUI

struct RampBeacon: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var cleared = false

    var body: some View {
        VStack(spacing: 28) {
            ZStack {
                ForEach([96, 156, 216], id: \.self) { diameter in
                    Circle()
                        .strokeBorder(RampInk.route.opacity(0.58), lineWidth: 1)
                        .frame(width: CGFloat(diameter), height: CGFloat(diameter))
                }
                Circle()
                    .fill(AngularGradient(stops: [
                        .init(color: .clear, location: 0.60),
                        .init(color: RampInk.signal.opacity(0.18), location: 0.94),
                        .init(color: RampInk.ember.opacity(0.7), location: 1)
                    ], center: .center))
                    .frame(width: 216, height: 216)
                    .rotationEffect(.degrees(cleared ? 325 : -30))
                Image(systemName: "airplane")
                    .font(.system(size: 49))
                    .foregroundStyle(RampInk.white)
                    .rotationEffect(.degrees(-40))
                    .offset(x: reduceMotion ? 0 : (cleared ? 20 : -40), y: reduceMotion ? 0 : (cleared ? -16 : 33))
            }
            .accessibilityHidden(true)

            VStack(spacing: 10) {
                Text("Ramp Relay")
                    .font(.rampTitle(.largeTitle))
                    .tracking(-1.1)
                    .foregroundStyle(RampInk.white)
                Text("GROUND OPERATIONS")
                    .font(.rampCode(.caption2))
                    .tracking(3)
                    .foregroundStyle(RampInk.ember)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(RadialGradient(colors: [RampInk.asphalt, RampInk.coal], center: .center,
                                   startRadius: 0, endRadius: 295).ignoresSafeArea())
        .onAppear {
            if !reduceMotion {
                withAnimation(.easeInOut(duration: 1.25)) { cleared = true }
            }
        }
        .accessibilityElement(children: .combine)
    }
}

struct RampTour: View {
    private struct Plate {
        let image: String
        let title: String
        let detail: String

        static let course = [
            Plate(image: "Apron", title: "Meet your first flight",
                  detail: "Read the shift brief for your aircraft, stand and departure time. The apron clock only moves when you dispatch a crew."),
            Plate(image: "BagTrain", title: "Send the right crew",
                  detail: "Open a ready work order. Choose a vehicle and its access lane. A wrong assignment costs one simulated minute."),
            Plate(image: "Tower", title: "Make the departure slot",
                  detail: "Release the aircraft for pushback, then review your timing in the logbook. Complete different shifts to open new stands.")
        ]
    }

    @State private var page = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let finish: () -> Void
    private var plate: Plate { Plate.course[page] }

    var body: some View {
        GeometryReader { proxy in
            let compact = proxy.size.height < 730
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        RelayInsignia()
                        Spacer()
                        Button("Skip guide", action: finish)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(RampInk.quiet)
                            .frame(minHeight: 44)
                    }
                    .padding(.bottom, 15)

                    TabView(selection: $page) {
                        ForEach(Plate.course.indices, id: \.self) { index in
                            Color.clear
                                .overlay(alignment: index == 2 ? .trailing : .center) {
                                    Image(Plate.course[index].image)
                                        .resizable()
                                        .scaledToFill()
                                }
                                .clipped()
                                .tag(index)
                                .accessibilityHidden(true)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .frame(height: min(365, max(185, proxy.size.height * (compact ? 0.33 : 0.39))))
                    .clipShape(RoundedRectangle(cornerRadius: 29, style: .continuous))
                    .shadow(color: RampInk.shadow, radius: 15, y: 7)

                    HStack(spacing: 7) {
                        ForEach(Plate.course.indices, id: \.self) { number in
                            Capsule()
                                .fill(number == 0 ? RampInk.signal : RampInk.fog)
                                .frame(width: number == 0 ? 32 : 7, height: 6)
                        }
                    }
                    .padding(.top, compact ? 17 : 25)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Page \(page + 1) of \(Plate.course.count)")

                    VStack(alignment: .leading, spacing: 14) {
                        Text(plate.title)
                            .font(.system(.largeTitle, weight: .bold))
                            .tracking(-1.3)
                            .foregroundStyle(RampInk.graphite)
                            .accessibilityAddTraits(.isHeader)
                        Text(plate.detail)
                            .font(.body)
                            .lineSpacing(5)
                            .foregroundStyle(RampInk.quiet)
                    }
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, compact ? 15 : 21)
                    .id(page)
                    .transition(.opacity)

                    Spacer(minLength: 32)

                    HStack(spacing: 12) {
                        if page > 0 {
                            Button { show(page - 1) } label: {
                                Image(systemName: "arrow.left")
                                    .font(.headline)
                                    .foregroundStyle(RampInk.graphite)
                                    .frame(width: 55, height: 55)
                                    .background(RampInk.white, in: RoundedRectangle(cornerRadius: 16))
                                    .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(RampInk.line))
                            }
                            .accessibilityLabel("Previous")
                        }
                        Button {
                            if page == Plate.course.count - 1 { finish() }
                            else { show(page + 1) }
                        } label: {
                            HStack {
                                Text(page == Plate.course.count - 1 ? "Open dispatch" : "Continue")
                                Spacer()
                                Image(systemName: "arrow.right")
                            }
                        }
                        .buttonStyle(RampAction())
                        .accessibilityIdentifier("tour-continue")
                    }
                }
                .padding(.top, 14)
                .padding(.horizontal, 22)
                .padding(.bottom, 22)
                .frame(minHeight: proxy.size.height)
            }
            .scrollIndicators(.hidden)
        }
        .background(RampStock())
    }

    private func show(_ index: Int) {
        withAnimation(reduceMotion ? nil : .snappy(duration: 0.33)) { page = index }
    }
}
