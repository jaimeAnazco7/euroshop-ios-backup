import SwiftUI
import DesignSystem

public enum EuroshopButtonStyle {
    case primary
    case secondary
    case ghost
}

public struct EuroshopButton: View {
    private let title: String
    private let style: EuroshopButtonStyle
    private let isLoading: Bool
    private let isDisabled: Bool
    private let action: () async -> Void

    @Environment(\.theme) private var theme

    public init(
        title: String,
        style: EuroshopButtonStyle = .primary,
        isLoading: Bool = false,
        isDisabled: Bool = false,
        action: @escaping () async -> Void
    ) {
        self.title = title
        self.style = style
        self.isLoading = isLoading
        self.isDisabled = isDisabled
        self.action = action
    }

    public var body: some View {
        Button {
            Task { await action() }
        } label: {
            ZStack {
                if isLoading {
                    ProgressView()
                        .tint(foregroundColor)
                        .scaleEffect(0.9)
                } else {
                    HStack(spacing: theme.spacing.sm) {
                        Text(title)
                            .font(theme.typography.button)
                            .foregroundStyle(foregroundColor)
                        if style == .primary {
                            Image(systemName: "arrow.right")
                                .font(theme.typography.button)
                                .foregroundStyle(foregroundColor)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(backgroundColor)
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(borderColor, lineWidth: style == .secondary ? 1.5 : 0)
            )
            .opacity(isDisabled && !isLoading ? 0.5 : 1)
        }
        .disabled(isDisabled || isLoading)
        .animation(.easeInOut(duration: 0.15), value: isLoading)
    }

    private var backgroundColor: Color {
        switch style {
        case .primary:   return theme.colors.brand
        case .secondary: return .clear
        case .ghost:     return .clear
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary:   return theme.colors.textOnPrimary
        case .secondary: return theme.colors.brand
        case .ghost:     return theme.colors.brand
        }
    }

    private var borderColor: Color {
        style == .secondary ? theme.colors.brand : .clear
    }
}
