import SwiftUI
import DesignSystem

struct AuthTextField: View {
    let placeholder: String
    @Binding var text: String
    let icon: Image?
    var keyboardType: UIKeyboardType
    var isSecure: Bool = false

    @Environment(\.theme) private var theme
    @State private var isPasswordVisible = false
  
    public init(
        placeholder: String,
        text: Binding<String>,
        icon: Image? = nil,
        isSecure: Bool = false,
        keyboardType: UIKeyboardType = .default
    ) {
        self.placeholder = placeholder
        self._text = text
        self.icon = icon
        self.isSecure = isSecure
        self.keyboardType = keyboardType
    }

    var body: some View {
        HStack(spacing: 14) {
          if let iconImg = icon {
              iconImg
                  .renderingMode(.template)
                  .resizable()
                  .scaledToFit()
                  .frame(width: 20, height: 20)
                  .foregroundStyle(theme.colors.dark.base)
          }

            ZStack(alignment: .leading) {
                if text.isEmpty {
                    Text(placeholder)
                        .foregroundStyle(theme.colors.grey.darkest)
                }
                fieldContent
                    .foregroundStyle(theme.colors.textPrimary)
            }
            .frame(maxWidth: .infinity)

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
        .frame(height: 56)
        .padding(.horizontal, 16)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(theme.colors.border, lineWidth: 1)
        )
    }

    @ViewBuilder
    private var fieldContent: some View {
        if isSecure && !isPasswordVisible {
            SecureField("", text: $text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        } else {
            TextField("", text: $text)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
    }
}
