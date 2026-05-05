import SwiftUI

public struct ColorTokens: Sendable {
    // Brand
    public let primary: Color
    public let primaryContainer: Color
    public let secondary: Color

    // Backgrounds
    public let background: Color
    public let surface: Color
    public let surfaceVariant: Color

    // Text
    public let textPrimary: Color
    public let textSecondary: Color
    public let textOnPrimary: Color
    public let textDisabled: Color

    // Semantic
    public let error: Color
    public let errorContainer: Color
    public let success: Color
    public let warning: Color

    // Structural
    public let border: Color
    public let divider: Color

    public init(
        primary: Color, primaryContainer: Color, secondary: Color,
        background: Color, surface: Color, surfaceVariant: Color,
        textPrimary: Color, textSecondary: Color, textOnPrimary: Color, textDisabled: Color,
        error: Color, errorContainer: Color, success: Color, warning: Color,
        border: Color, divider: Color
    ) {
        self.primary = primary; self.primaryContainer = primaryContainer; self.secondary = secondary
        self.background = background; self.surface = surface; self.surfaceVariant = surfaceVariant
        self.textPrimary = textPrimary; self.textSecondary = textSecondary
        self.textOnPrimary = textOnPrimary; self.textDisabled = textDisabled
        self.error = error; self.errorContainer = errorContainer
        self.success = success; self.warning = warning
        self.border = border; self.divider = divider
    }
}
