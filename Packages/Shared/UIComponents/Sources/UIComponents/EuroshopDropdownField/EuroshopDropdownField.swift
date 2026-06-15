import SwiftUI

public struct EuroshopDropdownField: View {
  private let label: String
  @Binding private var options: [DropdownOption]
  @Binding private var selected: DropdownOption?
  private let errorMessage: String?
  private let forceShowErrors: Bool
  
  @Environment(\.theme) private var theme
  @State private var isPresented: Bool = false
  @State private var hasInteracted: Bool = false
  
  private var shouldShowTitle: Bool {
    selected != nil
  }
  
  public init(
    label: String,
    options: Binding<[DropdownOption]>,
    selected: Binding<DropdownOption?>,
    errorMessage: String? = nil,
    forceShowErrors: Bool = false) {
      self.label = label
      self._options = options
      self._selected = selected
      self.errorMessage = errorMessage
      self.forceShowErrors = forceShowErrors
  }
  
  public var body: some View {
      VStack(alignment: .leading, spacing: theme.spacing.xs) {
          if shouldShowTitle {
              Text(label)
                  .font(theme.typography.input)
                  .foregroundStyle(theme.colors.textSecondary)
                  .transition(.opacity.combined(with: .move(edge: .top)))
                  .animation(
                      .easeInOut(duration: 0.2),
                      value: shouldShowTitle
                  )
          }

          HStack(spacing: theme.spacing.sm) {
              dropdownField
                  .font(theme.typography.bodyLarge)
                  .foregroundStyle(theme.colors.textPrimary)
          }
          .font(theme.typography.input)
          .padding(.horizontal, theme.spacing.md)
          .padding(.vertical, 14)
          .background(theme.colors.surface)
          .clipShape(RoundedRectangle(cornerRadius: theme.radius.md))
          .overlay(
              RoundedRectangle(cornerRadius: theme.radius.md)
                  .stroke(borderColor, lineWidth: errorMessage != nil ? 1.5 : 1)
          )
          .animation(.easeInOut(duration: 0.15), value: isPresented)
          .sheet(isPresented: $isPresented) {
            DropdownSelectionSheet(title: label, options: $options, selected: $selected)
          }
          .onChange(of: isPresented) { presented in
            if !presented {
              hasInteracted = true
            }
          }

          if shouldShowError, let error = errorMessage {
              Text(error)
                  .font(theme.typography.paragraphSmall)
                  .foregroundStyle(theme.colors.errorSemantic)
                  .transition(.opacity.combined(with: .move(edge: .top)))
          }
      }
      .animation(.easeInOut(duration: 0.15), value: errorMessage)
  }
  
  @ViewBuilder
  private var dropdownField: some View {
    Button {
      isPresented = true
    } label: {
      HStack {
        Text(
          selected?.label ?? label
        )
        .foregroundStyle(
          selected == nil ? .secondary : .primary
        )
        
        Spacer()
        
        Image(systemName: "chevron.down")
          .foregroundStyle(.secondary)
      }
      .contentShape(Rectangle())
      .frame(maxWidth: .infinity)
    }
    .buttonStyle(.plain)
  }
  
  private var borderColor: Color {
      if shouldShowError { return theme.colors.errorSemantic }
      return theme.colors.border
  }
  
  private var shouldShowError: Bool {
      guard errorMessage != nil else { return false }

      return forceShowErrors || hasInteracted
  }
}
