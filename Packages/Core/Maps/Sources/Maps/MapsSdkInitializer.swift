import GoogleMaps
import AppConfiguration

public final class MapsSdkInitializer {
    private let config: AppConfigurationProvider

    public init(config: AppConfigurationProvider) {
        self.config = config
    }

    public func initalize() {
        GMSServices.provideAPIKey(config.googleMapsKey)
    }
}
