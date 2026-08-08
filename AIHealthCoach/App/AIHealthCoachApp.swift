import SwiftUI

@main
struct AIHealthCoachApp: App {
    private let dependencies = AppDependencies.live()

    var body: some Scene {
        WindowGroup {
            AppShellView(dependencies: dependencies)
        }
    }
}
