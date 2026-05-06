import SwiftUI
import DesignSystem

@main
struct EuroshopApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .applyTheme(.euroshop)
        }
    }
}
