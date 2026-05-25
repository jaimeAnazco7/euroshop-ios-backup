import Foundation

/// Workshop service filter categories (domain; UI labels live in presentation).
enum WorkshopServiceCategory: String, CaseIterable, Hashable, Sendable {
    case wash
    case maintenance
    case paint
    case plating
}
