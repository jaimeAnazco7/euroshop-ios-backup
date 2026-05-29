import Foundation

public protocol MapLocationPermissionProviding {
    var isAuthorized: Bool { get }
    func requestPermissionIfNeeded()
}
