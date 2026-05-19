import Foundation
import SwiftUI
import UIKit
import DesignSystem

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
        UIColor(Color(hex: tintColorHex))
    }
}
