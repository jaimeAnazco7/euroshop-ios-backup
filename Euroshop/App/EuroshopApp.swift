import SwiftUI
import DesignSystem

@main
struct EuroshopApp: App {
    @State private var themeManager = ThemeManager.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.theme, themeManager.current)
                .environment(themeManager)
        }
    }
}
