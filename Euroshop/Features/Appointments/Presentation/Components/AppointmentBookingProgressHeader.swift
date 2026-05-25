import SwiftUI
import DesignSystem

/// Wizard progress bar + step label (Figma booking steps 01–03).
struct AppointmentBookingProgressHeader: View {
    let currentStep: Int
    let totalSteps: Int
    let stepLabel: String

    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let segmentActive = Color(hex: "#0C0E10")
        static let segmentInactive = Color(hex: "#DDE2E5")
        static let stepText = Color(hex: "#898D9E")
    }

    private enum Metrics {
        static let segmentHeight: CGFloat = 7
        static let segmentGap: CGFloat = 3
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: Metrics.segmentGap) {
                ForEach(1...totalSteps, id: \.self) { step in
                    Capsule()
                        .fill(step <= currentStep ? FigmaColor.segmentActive : FigmaColor.segmentInactive)
                        .frame(height: Metrics.segmentHeight)
                        .frame(maxWidth: .infinity)
                }
            }

            Text(stepLabel)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.stepText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
