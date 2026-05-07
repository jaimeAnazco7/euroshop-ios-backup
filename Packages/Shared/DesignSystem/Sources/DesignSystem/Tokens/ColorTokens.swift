import SwiftUI

// MARK: - Palette types

public struct DarkPalette: Sendable {
    public let lighter: Color
    public let light: Color
    public let base: Color
    public let dark: Color
    public let darker: Color
    public let darkest: Color
}

public struct ColorPalette: Sendable {
    public let lightest: Color
    public let lighter: Color
    public let light: Color
    public let base: Color
    public let darkest: Color
}

public struct TriColorPalette: Sendable {
    public let light: Color
    public let base: Color
    public let dark: Color
}

// MARK: - Token struct

public struct ColorTokens: Sendable {
    // Raw palettes
    public let dark: DarkPalette
    public let grey: ColorPalette
    public let primary: ColorPalette
    public let error: ColorPalette
    public let success: ColorPalette
    public let highlight: ColorPalette

    // Semantic tokens
    public let brand: Color
    public let brandContainer: Color
    public let background: Color
    public let surface: Color
    public let surfaceVariant: Color
    public let textPrimary: Color
    public let textSecondary: Color
    public let textOnPrimary: Color
    public let textDisabled: Color
    public let errorSemantic: Color
    public let errorContainer: Color
    public let successSemantic: Color
    public let border: Color
    public let divider: Color
    
    public let button: TriColorPalette

    public init(
        dark: DarkPalette,
        grey: ColorPalette,
        primary: ColorPalette,
        error: ColorPalette,
        success: ColorPalette,
        highlight: ColorPalette,
        brand: Color,
        brandContainer: Color,
        background: Color,
        surface: Color,
        surfaceVariant: Color,
        textPrimary: Color,
        textSecondary: Color,
        textOnPrimary: Color,
        textDisabled: Color,
        errorSemantic: Color,
        errorContainer: Color,
        successSemantic: Color,
        border: Color,
        divider: Color,
        button: TriColorPalette
    ) {
        self.dark = dark
        self.grey = grey
        self.primary = primary
        self.error = error
        self.success = success
        self.highlight = highlight
        self.brand = brand
        self.brandContainer = brandContainer
        self.background = background
        self.surface = surface
        self.surfaceVariant = surfaceVariant
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.textOnPrimary = textOnPrimary
        self.textDisabled = textDisabled
        self.errorSemantic = errorSemantic
        self.errorContainer = errorContainer
        self.successSemantic = successSemantic
        self.border = border
        self.divider = divider
        self.button = button
    }
}
