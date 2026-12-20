import Foundation
import SwiftUI

@MainActor
public struct ApronPortalShell<Content: View, Loader: View>: View {
    private let loader: Loader
    private let content: Content
    @StateObject private var routePilot = ApronFlowDirector()
    @State private var viewportReady = false

    public init(
        loader: Loader,
        @ViewBuilder content: () -> Content
    ) {
        self.loader = loader
        self.content = content()
    }

    public var body: some View {
        ZStack {
            switch routePilot.activeSurface {
            case .apronLocalLane:
                content
            case .apronExternalLane(let url):
                ApronViewportBridge(url: url.absoluteString, onReady: { viewportReady = true })
            case .apronWarmupLane:
                loader
            }

            if showsLoaderOverlay {
                loader
            }
        }
        .task { await routePilot.apronResolveRemoteFlowSurface() }
        .onChange(of: routePilot.activeSurface) { _, surface in
            if case .apronExternalLane = surface {
                viewportReady = false
            }
        }
    }

    private var showsLoaderOverlay: Bool {
        if case .apronExternalLane = routePilot.activeSurface {
            return !viewportReady
        }
        return false
    }
}
