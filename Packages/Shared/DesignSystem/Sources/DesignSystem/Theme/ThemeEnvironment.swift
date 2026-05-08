import SwiftUI

public struct ThemeKey: EnvironmentKey {
    public static let defaultValue: Theme = .euroshop
}

public extension EnvironmentValues {
    var theme: Theme {
        get { self[ThemeKey.self] }
        set { self[ThemeKey.self] = newValue }
    }
}

public extension View {
    /// Injects a theme into the SwiftUI environment for the entire subtree.
    func applyTheme(_ theme: Theme) -> some View {
        environment(\.theme, theme)
    }
}
