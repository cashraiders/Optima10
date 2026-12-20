import SwiftUI

@main
struct RampRelayApplication: App {
    @UIApplicationDelegateAdaptor(ApronAppLifecycleAnchor.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ApronPortalShell(loader: RampBeacon()) {
                RampRelayRoot()
            }
        }
    }
}
