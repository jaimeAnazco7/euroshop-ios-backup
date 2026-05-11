import SwiftUI

public struct ShadowToken: Sendable {
    public let color: Color
    public let radius: CGFloat
    public let x: CGFloat
    public let y: CGFloat
}

public struct ShadowTokens: Sendable {
    public let m: ShadowToken
    public let s: ShadowToken

    public init(m: ShadowToken, s: ShadowToken) {
        self.m = m
        self.s = s
    }
}

public extension View {
    func shadowM(_ shadows: ShadowTokens) -> some View {
        self.shadow(color: shadows.m.color, radius: shadows.m.radius, x: shadows.m.x, y: shadows.m.y)
    }

    func shadowS(_ shadows: ShadowTokens) -> some View {
        self.shadow(color: shadows.s.color, radius: shadows.s.radius, x: shadows.s.x, y: shadows.s.y)
    }
}
