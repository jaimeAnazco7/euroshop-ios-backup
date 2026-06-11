import SwiftUI
import DesignSystem

public struct EuroshopTextField: View {
    private let placeholder: String
    @Binding private var text: String
    private let icon: Image?
    private let isSecure: Bool
    private let keyboardType: UIKeyboardType
    private let errorMessage: String?
    private let forceShowErrors: Bool

    @Environment(\.theme) private var theme
    @FocusState private var isFocused: Bool
    @State private var isPasswordVisible = false
    @State private var hasBeenFocused = false
  
    private var shouldShowTitle: Bool {
        isFocused || !text.isEmpty
    }
  
    private var shouldShowIcon: Bool {
        icon != nil
    }

    public init(
        placeholder: String,
        text: Binding<String>,
        icon: Image? = nil,
        isSecure: Bool = false,
        keyboardType: UIKeyboardType = .default,
        errorMessage: String? = nil,
        forceShowErrors: Bool = false
    ) {
        self.placeholder = placeholder
        self._text = text
        self.icon = icon
        self.isSecure = isSecure
        self.keyboardType = keyboardType
        self.errorMessage = errorMessage
        self.forceShowErrors = forceShowErrors
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            if shouldShowTitle {
                Text(placeholder)
                  .font(theme.typography.input)
                  .foregroundStyle(theme.colors.textSecondary)
                  .transition(.opacity.combined(with: .move(edge: .top)))
                  .animation(
                      .easeInOut(duration: 0.2),
                      value: shouldShowTitle
                  )
            }

            HStack(spacing: theme.spacing.sm) {
                if shouldShowIcon {
                    icon?
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(theme.colors.dark.base)
                }
              
                inputField
                    .font(theme.typography.bodyLarge)
                    .foregroundStyle(theme.colors.textPrimary)
                    .focused($isFocused)

                if isSecure {
                    Button {
                        isPasswordVisible.toggle()
                    } label: {
                        (isPasswordVisible ? theme.icons.auth.eyeClose : theme.icons.auth.eyeOpen)
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(theme.colors.grey.darkest)
                    }
                    .buttonStyle(.plain)
                }
            }
            .font(theme.typography.input)
            .padding(.horizontal, theme.spacing.md)
            .padding(.vertical, 14)
            .background(theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.md))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.md)
                    .stroke(borderColor, lineWidth: isFocused || errorMessage != nil ? 1.5 : 1)
            )
            .animation(.easeInOut(duration: 0.15), value: isFocused)

            if shouldShowError, let error = errorMessage {
                Text(error)
                    .font(theme.typography.paragraphSmall)
                    .foregroundStyle(theme.colors.errorSemantic)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .animation(.easeInOut(duration: 0.15), value: errorMessage)
        .onChange(of: isFocused) { focused in
            if !focused {
                hasBeenFocused = true
            }
        }
    }

    @ViewBuilder
    private var inputField: some View {
        if isSecure && !isPasswordVisible {
            SecureField(placeholder, text: $text)
        } else {
            TextField(placeholder, text: $text)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
    }

    private var borderColor: Color {
        if shouldShowError { return theme.colors.errorSemantic }
        return isFocused ? theme.colors.brand : theme.colors.border
    }
  
    private var shouldShowError: Bool {
        guard errorMessage != nil else { return false }

        return forceShowErrors || hasBeenFocused
    }
}
