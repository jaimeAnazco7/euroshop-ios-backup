import CoreText
import Foundation

// Call DesignSystem.loadFonts() once at app startup (EuroshopApp.init).
// SPM bundles fonts as resources but does NOT auto-register them with Core Text,
// so Font.custom() won't find them until this runs.
// Enumerates all .ttf/.otf files in the bundle — no need to list them manually.
public enum DesignSystem {
    public static func loadFonts() {
        guard let resourceURL = Bundle.module.resourceURL else { return }
        let enumerator = FileManager.default.enumerator(
            at: resourceURL,
            includingPropertiesForKeys: nil,
            options: .skipsHiddenFiles
        )
        while let fileURL = enumerator?.nextObject() as? URL {
            let ext = fileURL.pathExtension.lowercased()
            guard ext == "ttf" || ext == "otf" else { continue }
            CTFontManagerRegisterFontsForURL(fileURL as CFURL, .process, nil)
        }
    }
}
