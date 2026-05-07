import SwiftUI
import DesignSystem

@main
struct EuroshopApp: App {
    init() {
        DesignSystem.loadFonts()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .applyTheme(.euroshop)
        }
    }
}
