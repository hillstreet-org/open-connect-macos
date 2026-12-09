import ClerkKit
import SwiftUI

@main
struct OpenConnectMacOSApp: App {
  init() {
    // Development instance key (public by design). For production builds,
    // replace with the production publishable key (clerk.open-connect.site).
    Clerk.configure(publishableKey: "pk_test_ZGVhci1jaXZldC02NDQxLmNsZXJrLmFjY291bnRzLmRldiQ")
  }

  var body: some Scene {
    WindowGroup {
      ContentView()
        .environment(Clerk.shared)
    }
  }
}
