import ClerkKit
import SwiftUI

struct ContentView: View {
  @Environment(Clerk.self) private var clerk

  var body: some View {
    VStack(spacing: 16) {
      if let user = clerk.user {
        Text("Hello, \(user.id)")
        Button("Sign out") {
          Task {
            do {
              try await clerk.auth.signOut()
            } catch {
              // Handle the error in your app.
            }
          }
        }
      } else {
        Text("You are signed out")
        Button("Sign up") {
          Task {
            do {
              try await clerk.auth.startHostedAuth(mode: .signUp)
            } catch {
              // Handle the error in your app.
            }
          }
        }
        Button("Sign in") {
          Task {
            do {
              try await clerk.auth.startHostedAuth(mode: .signIn)
            } catch {
              // Handle the error in your app.
            }
          }
        }
      }
    }
    .frame(minWidth: 360, minHeight: 220)
    .padding()
  }
}
