import SwiftUI

/// Aggregates all design tokens for a single brand/theme variant.
/// Create custom themes by providing different token sets.
public struct Theme: Sendable {
    public let id: String
    public let colors: ColorTokens
    public let typography: TypographyTokens
    public let spacing: SpacingTokens
    public let radius: RadiusTokens
    public let shadows: ShadowTokens
    public let icons: IconTokens

    public init(
        id: String,
        colors: ColorTokens,
        typography: TypographyTokens,
        spacing: SpacingTokens,
        radius: RadiusTokens,
        shadows: ShadowTokens,
        icons: IconTokens = .default
    ) {
        self.id = id
        self.colors = colors
        self.typography = typography
        self.spacing = spacing
        self.radius = radius
        self.shadows = shadows
        self.icons = icons
    }
}

public extension Theme {
    /// Returns a copy of this theme with only the typography replaced.
    func withTypography(_ typography: TypographyTokens) -> Theme {
        Theme(id: id, colors: colors, typography: typography, spacing: spacing, radius: radius, shadows: shadows, icons: icons)
    }
}
