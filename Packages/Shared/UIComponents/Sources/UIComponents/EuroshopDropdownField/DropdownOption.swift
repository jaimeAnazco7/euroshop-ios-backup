public struct DropdownOption: Identifiable {
  public let id: String
  public let label: String
  
  public init(id: String, label: String) {
    self.id = id
    self.label = label
  }
}
