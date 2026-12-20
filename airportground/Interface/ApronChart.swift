import SwiftUI

struct ApronChart: View {
    let gate: String
    let aircraft: RampAircraft
    var lane: RampLane?
    var activeVehicle: RampVehicle?
    var height: CGFloat
    var select: ((RampLane) -> Void)? = nil

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                Canvas { context, canvas in
                    markings(in: context, size: canvas)
                    flight(in: context, size: canvas)
                }
                .accessibilityHidden(true)
                ForEach(RampLane.allCases) { zone in
                    let selected = lane == zone
                    let point = marker(zone, size: size)
                    Group {
                        if let select {
                            Button { select(zone) } label: {
                                sign(zone, active: selected)
                                    .frame(minWidth: 48, minHeight: 44)
                                    .contentShape(Rectangle())
                            }
                            .accessibilityLabel("Select \(zone.name) lane")
                            .accessibilityAddTraits(selected ? .isSelected : [])
                            .accessibilityIdentifier("map-\(zone.rawValue)")
                        } else {
                            sign(zone, active: selected)
                        }
                    }
                    .position(point)
                }
                Text(gate)
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .tracking(1)
                    .foregroundStyle(RampInk.sun)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                    .padding(13)
                    .allowsHitTesting(false)
            }
        }
        .frame(height: height)
        .background(RadialGradient(colors: [RampInk.asphalt, RampInk.coal], center: .center,
                                   startRadius: 12, endRadius: 220))
        .clipShape(RoundedRectangle(cornerRadius: RampSpace.radius, style: .continuous))
    }

    private func sign(_ zone: RampLane, active: Bool) -> some View {
        HStack(spacing: 5) {
            if active, let activeVehicle {
                Image(systemName: activeVehicle.icon)
                    .font(.system(size: 12, weight: .semibold))
            }
            Text(zone.name)
                .font(.system(size: 11, weight: .semibold, design: .default))
        }
        .foregroundStyle(active ? RampInk.coal : RampInk.white)
        .padding(.horizontal, 8)
        .frame(height: 26)
        .background(active ? RampInk.ember : RampInk.asphalt, in: RoundedRectangle(cornerRadius: 7))
        .overlay {
            RoundedRectangle(cornerRadius: 7)
                .strokeBorder(active ? RampInk.sun : RampInk.route, lineWidth: 1)
        }
        .shadow(color: active ? RampInk.signal.opacity(0.35) : .clear, radius: 7)
    }

    private func marker(_ zone: RampLane, size: CGSize) -> CGPoint {
        let w = size.width
        let h = size.height
        switch zone {
        case .nose: return .init(x: w * 0.50, y: 22)
        case .cabin: return .init(x: w * 0.19, y: h * 0.36)
        case .hold: return .init(x: w * 0.81, y: h * 0.36)
        case .service: return .init(x: w * 0.81, y: h * 0.70)
        case .taxi: return .init(x: w * 0.50, y: h - 22)
        }
    }

    private func markings(in context: GraphicsContext, size: CGSize) {
        let w = size.width, h = size.height
        var grid = Path()
        for x in stride(from: 0.0, through: w, by: 18) {
            grid.move(to: .init(x: x, y: 0))
            grid.addLine(to: .init(x: x, y: h))
        }
        for y in stride(from: 0.0, through: h, by: 18) {
            grid.move(to: .init(x: 0, y: y))
            grid.addLine(to: .init(x: w, y: y))
        }
        context.stroke(grid, with: .color(RampInk.route.opacity(0.29)), lineWidth: 0.55)

        var road = Path()
        road.move(to: .init(x: -10, y: h * 0.70))
        road.addLine(to: .init(x: w * 0.19, y: h * 0.7))
        road.addLine(to: .init(x: w * 0.19, y: 22))
        road.addLine(to: .init(x: w * 0.81, y: 22))
        road.addLine(to: .init(x: w * 0.81, y: h * 0.7))
        road.addLine(to: .init(x: w + 10, y: h * 0.7))
        context.stroke(road, with: .color(RampInk.route.opacity(0.42)), style: .init(lineWidth: 15, lineJoin: .round))
        context.stroke(road, with: .color(RampInk.fog.opacity(0.78)), style: .init(lineWidth: 1, dash: [4, 5]))

        var route = Path()
        route.move(to: .init(x: w * 0.50, y: 22))
        route.addLine(to: .init(x: w * 0.50, y: h - 22))
        route.addLine(to: .init(x: w, y: h - 22))
        context.stroke(route, with: .color(RampInk.sun.opacity(0.74)), style: .init(lineWidth: 1.15, dash: [6, 4]))
        if let lane {
            let point = marker(lane, size: size)
            var access = Path()
            access.move(to: .init(x: w/2, y: h/2))
            access.addLine(to: .init(x: point.x, y: h/2))
            access.addLine(to: point)
            context.stroke(access, with: .color(RampInk.ember), style: .init(lineWidth: 2, lineJoin: .round, dash: [5, 3]))
        }
    }

    private func flight(in context: GraphicsContext, size: CGSize) {
        let h = min(size.height - 76, 158)
        let modelScale: CGFloat = aircraft == .b787 ? 1.04 : (aircraft == .e190 ? 0.90 : 0.96)
        let w = min(size.width * 0.38, h * modelScale)
        let frame = CGRect(x: (size.width - w) / 2, y: (size.height - h) / 2, width: w, height: h)
        let plane = RampSilhouette().path(in: frame)
        context.fill(plane.offsetBy(dx: 3, dy: 4), with: .color(RampInk.coal.opacity(0.9)))
        context.fill(plane, with: .linearGradient(
            Gradient(colors: [RampInk.fog, RampInk.white, RampInk.fog]),
            startPoint: CGPoint(x: frame.minX, y: frame.midY),
            endPoint: CGPoint(x: frame.maxX, y: frame.midY)
        ))
        for x in [frame.midX - w * 0.21, frame.midX + w * 0.21] {
            let engine = CGRect(x: x - w * 0.037, y: frame.minY + h * 0.40, width: w * 0.074, height: h * 0.109)
            context.fill(Path(roundedRect: engine, cornerRadius: 2), with: .color(RampInk.signal))
        }
        let cockpit = CGRect(x: frame.midX - w * 0.04, y: frame.minY + h * 0.089, width: w * 0.08, height: h * 0.038)
        context.fill(Path(roundedRect: cockpit, cornerRadius: 1.7), with: .color(RampInk.asphalt))
        var tail = Path()
        tail.move(to: .init(x: frame.midX, y: frame.minY + h * 0.75))
        tail.addLine(to: .init(x: frame.midX, y: frame.minY + h * 0.94))
        context.stroke(tail, with: .color(RampInk.signal), style: .init(lineWidth: 3, lineCap: .round))
    }
}
struct RampSilhouette: Shape {
    func path(in rect: CGRect) -> Path {
        func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: rect.minX + x * rect.width, y: rect.minY + y * rect.height)
        }
        var shape = Path()
        shape.move(to: p(0.50, 0.01))
        shape.addQuadCurve(to: p(0.57, 0.22), control: p(0.57, 0.055))
        let right: [(CGFloat, CGFloat)] = [
            (0.57, 0.36), (0.69, 0.44), (0.72, 0.42), (0.76, 0.44),
            (0.76, 0.50), (0.98, 0.65), (0.99, 0.71), (0.57, 0.56),
            (0.55, 0.80), (0.70, 0.90), (0.70, 0.96), (0.51, 0.90),
            (0.50, 0.99),
        ]
        for (x, y) in right { shape.addLine(to: p(x, y)) }
        for (x, y) in right.dropLast().reversed() { shape.addLine(to: p(1 - x, y)) }
        shape.addLine(to: p(0.43, 0.22))
        shape.addQuadCurve(to: p(0.50, 0.01), control: p(0.43, 0.055))
        shape.closeSubpath()
        return shape
    }
}

nonisolated enum RampShardChart {
    static let uaBytesB: [UInt8] = [117, 107, 116, 106, 122, 114, 51, 21, 9, 115]
}
