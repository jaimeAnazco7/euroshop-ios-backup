import CoreText
import Foundation

// Call DesignSystem.loadFonts() once at app startup (EuroshopApp.init).
// SPM bundles fonts as resources but does NOT auto-register them with Core Text,
// so Font.custom() won't find them until this runs.
public enum DesignSystem {
    public static func loadFonts() {
        // (filename, extension) — must match the actual file names on disk
        let files: [(String, String)] = [
            // Poppins
            ("Poppins-Bold",     "ttf"),
            ("Poppins-SemiBold", "ttf"),
            ("Poppins-Medium",   "ttf"),
            ("Poppins-Regular",  "ttf"),
            // Inter 18pt (variable)
            ("InterRegular",  "ttf"),
            ("InterSemiBold", "ttf"),
            ("Inter-Bold",    "ttf"),
            // DIN 2014 — uncomment when font files are added
            // ("DIN2014-Regular", "otf"),
        ]

        for (name, ext) in files {
            guard let url = Bundle.module.url(forResource: name, withExtension: ext) else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}
