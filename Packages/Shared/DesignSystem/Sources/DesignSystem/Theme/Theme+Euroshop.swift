import SwiftUI

// MARK: - Default Euroshop theme

public extension Theme {
    /// Default Euroshop brand theme. Colors adapt automatically to light/dark mode.
    static let euroshop = Theme(
        id: "euroshop",
        colors: .euroshop,
        typography: .default,
        spacing: .default,
        radius: .default
    )
}

// MARK: - Color palette

public extension ColorTokens {
    static let euroshop = ColorTokens(
        primary: .dynamic(
            light: Color(hex: "#1A56DB"),
            dark:  Color(hex: "#3B82F6")
        ),
        primaryContainer: .dynamic(
            light: Color(hex: "#EBF2FF"),
            dark:  Color(hex: "#1E3A5F")
        ),
        secondary: .dynamic(
            light: Color(hex: "#FF6B35"),
            dark:  Color(hex: "#FF8C5A")
        ),
        background: .dynamic(
            light: Color(hex: "#FFFFFF"),
            dark:  Color(hex: "#0F172A")
        ),
        surface: .dynamic(
            light: Color(hex: "#F8FAFC"),
            dark:  Color(hex: "#1E293B")
        ),
        surfaceVariant: .dynamic(
            light: Color(hex: "#F1F5F9"),
            dark:  Color(hex: "#334155")
        ),
        textPrimary: .dynamic(
            light: Color(hex: "#0F172A"),
            dark:  Color(hex: "#F8FAFC")
        ),
        textSecondary: .dynamic(
            light: Color(hex: "#64748B"),
            dark:  Color(hex: "#94A3B8")
        ),
        textOnPrimary: Color.white,
        textDisabled: .dynamic(
            light: Color(hex: "#CBD5E1"),
            dark:  Color(hex: "#475569")
        ),
        error: .dynamic(
            light: Color(hex: "#DC2626"),
            dark:  Color(hex: "#F87171")
        ),
        errorContainer: .dynamic(
            light: Color(hex: "#FEF2F2"),
            dark:  Color(hex: "#2D0A0A")
        ),
        success: .dynamic(
            light: Color(hex: "#16A34A"),
            dark:  Color(hex: "#4ADE80")
        ),
        warning: .dynamic(
            light: Color(hex: "#D97706"),
            dark:  Color(hex: "#FCD34D")
        ),
        border: .dynamic(
            light: Color(hex: "#E2E8F0"),
            dark:  Color(hex: "#334155")
        ),
        divider: .dynamic(
            light: Color(hex: "#F1F5F9"),
            dark:  Color(hex: "#1E293B")
        )
    )
}
