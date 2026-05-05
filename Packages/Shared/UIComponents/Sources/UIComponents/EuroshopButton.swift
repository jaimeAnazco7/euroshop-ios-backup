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
                    Text(title)
                        .font(theme.typography.labelLarge)
                        .foregroundStyle(foregroundColor)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.md))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.md)
                    .stroke(borderColor, lineWidth: style == .secondary ? 1.5 : 0)
            )
            .opacity(isDisabled && !isLoading ? 0.5 : 1)
        }
        .disabled(isDisabled || isLoading)
        .animation(.easeInOut(duration: 0.15), value: isLoading)
    }

    private var backgroundColor: Color {
        switch style {
        case .primary:   return theme.colors.primary
        case .secondary: return .clear
        case .ghost:     return .clear
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary:   return theme.colors.textOnPrimary
        case .secondary: return theme.colors.primary
        case .ghost:     return theme.colors.primary
        }
    }

    private var borderColor: Color {
        style == .secondary ? theme.colors.primary : .clear
    }
}
