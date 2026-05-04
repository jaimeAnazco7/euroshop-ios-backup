import Foundation
import UIKit

public struct MapMarkerStyle: Equatable {
    public let iconSystemName: String
    public let tintColorHex: String

    public init(
        iconSystemName: String = "mappin.circle.fill",
        tintColorHex: String = "#007AFF"
    ) {
        self.iconSystemName = iconSystemName
        self.tintColorHex = tintColorHex
    }

    var tintColor: UIColor {
        UIColor(hex: tintColorHex) ?? .systemBlue
    }
}

private extension UIColor {
    convenience init?(hex: String) {
        let cleaned = hex.replacingOccurrences(of: "#", with: "")
        guard cleaned.count == 6, let value = Int(cleaned, radix: 16) else {
            return nil
        }

        self.init(
            red: CGFloat((value >> 16) & 0xFF) / 255.0,
            green: CGFloat((value >> 8) & 0xFF) / 255.0,
            blue: CGFloat(value & 0xFF) / 255.0,
            alpha: 1.0
        )
    }
}
