import Foundation

enum PromotionMockDefaults {
    static func date(year: Int, month: Int, day: Int) -> Date {
        Calendar(identifier: .gregorian).date(
            from: DateComponents(year: year, month: month, day: day)
        ) ?? .now
    }
}
