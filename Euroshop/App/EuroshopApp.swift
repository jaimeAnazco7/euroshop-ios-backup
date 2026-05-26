import SwiftUI
import DesignSystem
import UIComponents

@main
struct EuroshopApp: App {
    init() {
        DesignSystem.loadFonts()
        if let apiKey = Bundle.main.object(forInfoDictionaryKey: "GOOGLE_MAPS_API_KEY") as? String {
            MapsSDKBootstrap.configure(apiKey: apiKey)
        }
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .applyTheme(.euroshop)
        }
    }
}
