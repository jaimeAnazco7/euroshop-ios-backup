import CoreGraphics

public struct RadiusTokens: Sendable {
    public let none: CGFloat
    public let xs: CGFloat
    public let sm: CGFloat
    public let md: CGFloat
    public let lg: CGFloat
    public let xl: CGFloat
    /// Use for pill-shaped elements.
    public let full: CGFloat

    public init(
        none: CGFloat, xs: CGFloat, sm: CGFloat,
        md: CGFloat, lg: CGFloat, xl: CGFloat, full: CGFloat
    ) {
        self.none = none; self.xs = xs; self.sm = sm
        self.md = md; self.lg = lg; self.xl = xl; self.full = full
    }
}

public extension RadiusTokens {
    static let `default` = RadiusTokens(
        none: 0, xs: 4, sm: 8, md: 12, lg: 16, xl: 24, full: 999
    )
}
