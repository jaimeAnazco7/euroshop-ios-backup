import Foundation
import UIKit

public protocol DeviceInfoProvider: Sendable {
    var appVersion: String { get }
    var deviceInfo: String { get }
}

public final class DefaultDeviceInfoProvider: DeviceInfoProvider, @unchecked Sendable {
    public init() {}

    public var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown"
    }

    public var deviceInfo: String {
        let device = UIDevice.current
        return "\(device.model) - iOS \(device.systemVersion)"
    }
}