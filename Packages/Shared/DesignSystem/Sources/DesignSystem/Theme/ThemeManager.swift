import Observation

/// Observable singleton that owns the active theme.
/// Inject the current theme into the SwiftUI environment at the app root:
///
/// ```swift
/// .environment(\.theme, ThemeManager.shared.current)
/// ```
///
/// To switch themes at runtime (e.g. for A/B branding):
/// ```swift
/// ThemeManager.shared.apply(.myCustomTheme)
/// ```
@Observable
public final class ThemeManager: @unchecked Sendable {
    public static let shared = ThemeManager()

    public private(set) var current: Theme = .euroshop

    private init() {}

    public func apply(_ theme: Theme) {
        current = theme
    }
}
