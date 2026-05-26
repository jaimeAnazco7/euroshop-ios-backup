import Foundation

/// Figma / simulator defaults for Mis Cupones. Lives in Data mocks — not on domain entities.
enum CouponMockDefaults {
    static func date(year: Int, month: Int, day: Int) -> Date {
        Calendar(identifier: .gregorian).date(
            from: DateComponents(year: year, month: month, day: day)
        ) ?? .now
    }
}
