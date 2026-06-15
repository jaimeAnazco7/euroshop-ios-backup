import SwiftUI
import DesignSystem
import UIComponents

@main
struct EuroshopApp: App {
    init() {
        DesignSystem.loadFonts()
        DependencyContainer.shared.mapSdk.initalize()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .applyTheme(.euroshop)
        }
    }
}
