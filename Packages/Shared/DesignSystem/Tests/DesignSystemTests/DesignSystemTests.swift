import Testing
@testable import DesignSystem

@Suite("DesignSystem")
struct DesignSystemTests {
    @Test func defaultThemeHasExpectedId() {
        #expect(Theme.euroshop.id == "euroshop")
    }

    @Test func defaultSpacingValues() {
        let spacing = SpacingTokens.default
        #expect(spacing.xs == 4)
        #expect(spacing.sm == 8)
        #expect(spacing.md == 16)
        #expect(spacing.lg == 24)
    }

    @Test func defaultRadiusValues() {
        let radius = RadiusTokens.default
        #expect(radius.none == 0)
        #expect(radius.full == 999)
    }
}
