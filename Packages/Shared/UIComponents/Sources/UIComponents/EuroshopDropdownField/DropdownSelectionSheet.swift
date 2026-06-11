import SwiftUI

public struct DropdownSelectionSheet: View {
  let title: String
  @Binding var options: [DropdownOption]
  @Binding var selected: DropdownOption?
  @Environment(\.dismiss) private var dismiss
  
  public init(title: String, options: Binding<[DropdownOption]>, selected: Binding<DropdownOption?>) {
    self.title = title
    self._options = options
    self._selected = selected
  }
  
  public var body: some View {
    NavigationStack {
      List {
        ForEach(options) {
          option in Button {
            selected = option
            dismiss()
          } label: {
            HStack {
              Text (option.label)
              
              Spacer()
              
              if selected?.id == option.id {
                Image(systemName: "checkmark")
                  .foregroundStyle(.blue)
              }
            }
          }
          .foregroundStyle(.primary)
        }
      }
      .navigationTitle(title)
      .navigationBarTitleDisplayMode(.inline)
    }
  }
}
