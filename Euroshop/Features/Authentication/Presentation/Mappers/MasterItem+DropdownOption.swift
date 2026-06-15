import UIComponents

extension MasterItem {
    func toDropdownOption() -> DropdownOption {
        DropdownOption(
            id: id,
            label: description
        )
    }
}
