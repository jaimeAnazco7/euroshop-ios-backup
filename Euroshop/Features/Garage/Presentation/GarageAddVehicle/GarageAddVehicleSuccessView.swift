import SwiftUI
import UIKit
import DesignSystem

/// Success screen after adding a vehicle (Figma "Éxito - Añadir Carro", flow screen 5).
struct GarageAddVehicleSuccessView: View {
    let addedVehicleId: String

    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    private enum Asset {
        /// White check stroke from Figma `icon-ic_check` (`34_path.png`).
        static let successCheckmark = "GarageAddVehicleSuccessCheckmark"
    }

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let contentWidth: CGFloat = 284
        static let badgeSize: CGFloat = 120
        static let buttonHeight: CGFloat = 52
        static let buttonRadius: CGFloat = 16
    }

    /// Figma tokens (L-06).
    private enum FigmaColor {
        static let successGreen = Color(hex: "#54D62C")
        static let successGreenSoft = Color(hex: "#54D62C").opacity(0.18)
        static let title = Color(hex: "#212B36")
        static let subtitle = Color(hex: "#525252")
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(spacing: 24) {
                successBadge
                textBlock
                primaryButton
            }
            .frame(maxWidth: Metrics.contentWidth)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal, Metrics.hPad)
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var successBadge: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 36, style: .continuous)
                .fill(FigmaColor.successGreenSoft)
                .frame(width: Metrics.badgeSize, height: Metrics.badgeSize)

            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(FigmaColor.successGreen)
                .frame(width: 88, height: 88)

            successCheckmark
        }
    }

    @ViewBuilder
    private var successCheckmark: some View {
        if UIImage(named: Asset.successCheckmark) != nil {
            Image(Asset.successCheckmark)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(theme.colors.textOnPrimary)
        } else {
            Image(systemName: "checkmark")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(theme.colors.textOnPrimary)
        }
    }

    private var textBlock: some View {
        VStack(spacing: 4) {
            Text("Carro añadido con éxito")
                .font(theme.typography.title2)
                .fontWeight(.semibold)
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)

            Text("Lorem ipsum dolor sit amet consectetur.")
                .font(theme.typography.bodySmall)
                .foregroundStyle(FigmaColor.subtitle)
                .multilineTextAlignment(.center)
        }
    }

    private var primaryButton: some View {
        Button {
            router.pendingGarageVehicleIdAfterAdd = addedVehicleId
            router.pop(count: 2)
        } label: {
            Text("Ir a Garage")
                .font(theme.typography.button)
                .fontWeight(.medium)
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.buttonHeight)
                .background(theme.colors.textPrimary)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Ir a Garage")
    }
}
