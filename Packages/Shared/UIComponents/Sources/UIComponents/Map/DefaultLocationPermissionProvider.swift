import CoreLocation
import Foundation

public final class DefaultLocationPermissionProvider: NSObject, MapLocationPermissionProviding {
    private let locationManager: CLLocationManager

    public override convenience init() {
        self.init(locationManager: CLLocationManager())
    }

    init(locationManager: CLLocationManager) {
        self.locationManager = locationManager
        super.init()
    }

    public var isAuthorized: Bool {
        switch locationManager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            return true
        default:
            return false
        }
    }

    public func requestPermissionIfNeeded() {
        guard !isAuthorized else { return }
        locationManager.requestWhenInUseAuthorization()
    }
}
