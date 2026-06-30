import UIComponents

extension ProfileCatalogItem {
    func toDropdownOption() -> DropdownOption {
        DropdownOption(id: id, label: description)
    }
}
