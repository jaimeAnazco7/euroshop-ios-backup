import SwiftUI

// MARK: - Vehicle theme variants
//
// Un tema por variante de vehículo: define colores + tipografía.
// Para agregar una marca nueva: añadir ColorTokens, Theme y un case en named().

// MARK: - Mazda · negro + blanco + PlayfairDisplay

public extension ColorTokens {
    static let mazda = ColorTokens(
         dark: DarkPalette(
            lighter: Color(hex: "#72777A"),
            light:   Color(hex: "#6C7072"),
            base:    Color(hex: "#404446"),
            dark:    Color(hex: "#303437"),
            darker:  Color(hex: "#202325"),
            darkest: Color(hex: "#121214")
        ),
        grey: ColorPalette(
            lightest: Color(hex: "#F9FAFB"),
            lighter:  Color(hex: "#F3F4F6"),
            light:    Color(hex: "#E5E7EB"),
            base:     Color(hex: "#D1D5DB"),
            darkest:  Color(hex: "#9CA3AF")
        ),
        primary: ColorPalette(
            lightest: Color(hex: "#E6FEFF"),
            lighter:  Color(hex: "#A5F3FC"),
            light:    Color(hex: "#22D3EE"),
            base:     Color(hex: "#06B6D4"),
            darkest:  Color(hex: "#0D3B44")
        ),
        error: ColorPalette(
            lightest: Color(hex: "#FFF1F2"),
            lighter:  Color(hex: "#FCA5A5"),
            light:    Color(hex: "#F87171"),
            base:     Color(hex: "#EF4444"),
            darkest:  Color(hex: "#B91C1C")
        ),
        success: ColorPalette(
            lightest: Color(hex: "#F0FDF4"),
            lighter:  Color(hex: "#BBF7D0"),
            light:    Color(hex: "#4ADE80"),
            base:     Color(hex: "#22C55E"),
            darkest:  Color(hex: "#15803D")
        ),
        highlight: ColorPalette(
            lightest: Color(hex: "#EFF6FF"),
            lighter:  Color(hex: "#BFDBFE"),
            light:    Color(hex: "#60A5FA"),
            base:     Color(hex: "#3B82F6"),
            darkest:  Color(hex: "#1D6A8C")
        ),
        brand: .dynamic(
            light: Color(hex: "#06B6D4"),
            dark:  Color(hex: "#22D3EE")
        ),
        brandContainer: .dynamic(
            light: Color(hex: "#E6FEFF"),
            dark:  Color(hex: "#0D3B44")
        ),
        background: .dynamic(
            light: Color(hex: "#F9FAFB"),
            dark:  Color(hex: "#04080D")
        ),
        surface: .dynamic(
            light: Color(hex: "#FFFFFF"),
            dark:  Color(hex: "#1A2028")
        ),
        surfaceVariant: .dynamic(
            light: Color(hex: "#F3F4F6"),
            dark:  Color(hex: "#252D38")
        ),
        textPrimary: .dynamic(
            light: Color(hex: "#404649"),
            dark:  Color(hex: "#F9FAFB")
        ),
        textSecondary: .dynamic(
            light: Color(hex: "#6B7280"),
            dark:  Color(hex: "#9CA3AF")
        ),
        textOnPrimary: Color.white,
        textDisabled: .dynamic(
            light: Color(hex: "#D1D5DB"),
            dark:  Color(hex: "#3D4550")
        ),
        errorSemantic: .dynamic(
            light: Color(hex: "#EF4444"),
            dark:  Color(hex: "#F87171")
        ),
        errorContainer: .dynamic(
            light: Color(hex: "#FFF1F2"),
            dark:  Color(hex: "#2D0A0A")
        ),
        successSemantic: .dynamic(
            light: Color(hex: "#22C55E"),
            dark:  Color(hex: "#4ADE80")
        ),
        border: .dynamic(
            light: Color(hex: "#BCBCBC"),
            dark:  Color(hex: "#3D4550")
        ),
        divider: .dynamic(
            light: Color(hex: "#F3F4F6"),
            dark:  Color(hex: "#1A2028")
        ),
        button: TriColorPalette(
            light: Color(hex: "#F8FDFF"),
            base: Color(hex: "#242930"),
            dark: Color(hex: "#191C21")
        )
    )
}

// MARK: - Toyota · gris + blanco + CossetteTexte

public extension ColorTokens {
    static let toyota = ColorTokens(
         dark: DarkPalette(
            lighter: Color(hex: "#72777A"),
            light:   Color(hex: "#6C7072"),
            base:    Color(hex: "#404446"),
            dark:    Color(hex: "#303437"),
            darker:  Color(hex: "#202325"),
            darkest: Color(hex: "#121214")
        ),
        grey: ColorPalette(
            lightest: Color(hex: "#F9FAFB"),
            lighter:  Color(hex: "#F3F4F6"),
            light:    Color(hex: "#E5E7EB"),
            base:     Color(hex: "#D1D5DB"),
            darkest:  Color(hex: "#9CA3AF")
        ),
        primary: ColorPalette(
            lightest: Color(hex: "#E6FEFF"),
            lighter:  Color(hex: "#A5F3FC"),
            light:    Color(hex: "#22D3EE"),
            base:     Color(hex: "#06B6D4"),
            darkest:  Color(hex: "#0D3B44")
        ),
        error: ColorPalette(
            lightest: Color(hex: "#FFF1F2"),
            lighter:  Color(hex: "#FCA5A5"),
            light:    Color(hex: "#F87171"),
            base:     Color(hex: "#EF4444"),
            darkest:  Color(hex: "#B91C1C")
        ),
        success: ColorPalette(
            lightest: Color(hex: "#F0FDF4"),
            lighter:  Color(hex: "#BBF7D0"),
            light:    Color(hex: "#4ADE80"),
            base:     Color(hex: "#22C55E"),
            darkest:  Color(hex: "#15803D")
        ),
        highlight: ColorPalette(
            lightest: Color(hex: "#EFF6FF"),
            lighter:  Color(hex: "#BFDBFE"),
            light:    Color(hex: "#60A5FA"),
            base:     Color(hex: "#3B82F6"),
            darkest:  Color(hex: "#1D6A8C")
        ),
        brand: .dynamic(
            light: Color(hex: "#06B6D4"),
            dark:  Color(hex: "#22D3EE")
        ),
        brandContainer: .dynamic(
            light: Color(hex: "#E6FEFF"),
            dark:  Color(hex: "#0D3B44")
        ),
        background: .dynamic(
            light: Color(hex: "#F9FAFB"),
            dark:  Color(hex: "#04080D")
        ),
        surface: .dynamic(
            light: Color(hex: "#FFFFFF"),
            dark:  Color(hex: "#1A2028")
        ),
        surfaceVariant: .dynamic(
            light: Color(hex: "#F3F4F6"),
            dark:  Color(hex: "#252D38")
        ),
        textPrimary: .dynamic(
            light: Color(hex: "#404649"),
            dark:  Color(hex: "#F9FAFB")
        ),
        textSecondary: .dynamic(
            light: Color(hex: "#6B7280"),
            dark:  Color(hex: "#9CA3AF")
        ),
        textOnPrimary: Color.white,
        textDisabled: .dynamic(
            light: Color(hex: "#D1D5DB"),
            dark:  Color(hex: "#3D4550")
        ),
        errorSemantic: .dynamic(
            light: Color(hex: "#EF4444"),
            dark:  Color(hex: "#F87171")
        ),
        errorContainer: .dynamic(
            light: Color(hex: "#FFF1F2"),
            dark:  Color(hex: "#2D0A0A")
        ),
        successSemantic: .dynamic(
            light: Color(hex: "#22C55E"),
            dark:  Color(hex: "#4ADE80")
        ),
        border: .dynamic(
            light: Color(hex: "#BCBCBC"),
            dark:  Color(hex: "#3D4550")
        ),
        divider: .dynamic(
            light: Color(hex: "#F3F4F6"),
            dark:  Color(hex: "#1A2028")
        ),
        button: TriColorPalette(
            light: Color(hex: "#F8FDFF"),
            base: Color(hex: "#242930"),
            dark: Color(hex: "#191C21")
        )
    )
}

// MARK: - Theme instances + factory

public extension Theme {
    static let mazda = Theme(
        id: "mazda",
        colors: .mazda,
        typography: .playfair,
        spacing: .default,
        radius: .default,
        shadows: .default
    )

    static let toyota = Theme(
        id: "toyota",
        colors: .toyota,
        typography: .cossette,
        spacing: .default,
        radius: .default,
        shadows: .default
    )

    /// Resuelve el tema por clave de variante. `nil` → el llamador usa el tema global de la app.
    /// Para agregar una marca: añadir un case aquí y su definición arriba en este mismo archivo.
    static func named(_ key: String) -> Theme? {
        switch key.lowercased() {
        case "mazda":  return .mazda
        case "toyota": return .toyota
        default:       return nil
        }
    }
}
