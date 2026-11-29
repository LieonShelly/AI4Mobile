import SwiftUI

@main
struct ExampleAppApp: App {
    @State private var session = SessionService()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(session)
        }
    }
}
