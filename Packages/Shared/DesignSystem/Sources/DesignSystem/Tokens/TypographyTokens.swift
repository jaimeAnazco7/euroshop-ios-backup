import SwiftUI

public struct TypographyTokens: Sendable {
    // Titles — Poppins Bold
    public let title1: Font   // 48pt / 56pt line height
    public let title2: Font   // 32pt / 36pt line height

    // Paragraph — Inter Regular
    public let paragraphLarge: Font    // 16pt / 20pt
    public let paragraphMedium: Font   // 14pt / 18pt
    public let paragraphSmall: Font    // 12pt / 16pt
    public let paragraphXSmall: Font   // 10pt / 14pt

    // Body — Inter Regular
    public let bodyLarge: Font    // 16pt / 20pt
    public let bodyMedium: Font   // 14pt / 18pt
    public let bodySmall: Font    // 12pt / 16pt
    public let bodyXSmall: Font   // 10pt / 14pt

    // Components — DIN 2014
    public let button: Font  // 16pt DIN 2014
    public let chips: Font   // 16pt DIN 2014
    public let input: Font   // 16pt DIN 2014
    public let link: Font    // 16pt DIN 2014 (caller adds underline)

    // Backward-compat alias used by EuroshopButton
    public var labelLarge: Font { button }

    public init(
        title1: Font, title2: Font,
        paragraphLarge: Font, paragraphMedium: Font, paragraphSmall: Font, paragraphXSmall: Font,
        bodyLarge: Font, bodyMedium: Font, bodySmall: Font, bodyXSmall: Font,
        button: Font, chips: Font, input: Font, link: Font
    ) {
        self.title1 = title1; self.title2 = title2
        self.paragraphLarge = paragraphLarge; self.paragraphMedium = paragraphMedium
        self.paragraphSmall = paragraphSmall; self.paragraphXSmall = paragraphXSmall
        self.bodyLarge = bodyLarge; self.bodyMedium = bodyMedium
        self.bodySmall = bodySmall; self.bodyXSmall = bodyXSmall
        self.button = button; self.chips = chips; self.input = input; self.link = link
    }
}

public extension TypographyTokens {
    // PostScript names extracted from the actual font files via Core Text.
    enum FontName {
        static let poppinsBold    = "Poppins-Bold"
        static let poppinsSemiBold = "Poppins-SemiBold"
        static let interRegular   = "Inter18pt-Regular"
        static let din2014Regular = "DIN2014-Regular"   // update when DIN 2014 file is added
    }

    static let `default` = TypographyTokens(
        title1: .custom(FontName.poppinsBold, size: 48),
        title2: .custom(FontName.poppinsSemiBold, size: 32),
        paragraphLarge:  .custom(FontName.interRegular, size: 16),
        paragraphMedium: .custom(FontName.interRegular, size: 14),
        paragraphSmall:  .custom(FontName.interRegular, size: 12),
        paragraphXSmall: .custom(FontName.interRegular, size: 10),
        bodyLarge:  .custom(FontName.interRegular, size: 16),
        bodyMedium: .custom(FontName.interRegular, size: 14),
        bodySmall:  .custom(FontName.interRegular, size: 12),
        bodyXSmall: .custom(FontName.interRegular, size: 10),
        // DIN 2014 not yet available — falls back to system until font file is added
        button: .custom(FontName.poppinsSemiBold, size: 16),
        chips:  .custom(FontName.interRegular, size: 16),
        input:  .custom(FontName.interRegular, size: 16),                   
        link:   .custom(FontName.interRegular, size: 16)                     
    )
}
