import SwiftUI
import DesignSystem

/// Bottom navigation for the booking wizard (Regresar / Siguiente).
struct AppointmentBookingFooter: View {
    let canContinue: Bool
    let primaryButtonTitle: String
    let onBack: () -> Void
    let onNext: () -> Void

    init(
        canContinue: Bool,
        primaryButtonTitle: String = "Siguiente",
        onBack: @escaping () -> Void,
        onNext: @escaping () -> Void
    ) {
        self.canContinue = canContinue
        self.primaryButtonTitle = primaryButtonTitle
        self.onBack = onBack
        self.onNext = onNext
    }

    @Environment(\.theme) private var theme

    private enum Asset {
        static let chevronLeft = "AppointmentBookingIconChevronLeft"
    }

    private enum FigmaColor {
        static let backText = Color(hex: "#898D9E")
        static let backBorder = Color(hex: "#DDE2E5")
        static let primaryButton = Color(hex: "#000000")
    }

    private enum Metrics {
        static let buttonHeight: CGFloat = 47
        static let buttonMinWidth: CGFloat = 109
    }

    var body: some View {
        HStack {
            Button(action: onBack) {
                HStack(spacing: 4) {
                    catalogIcon(Asset.chevronLeft, size: 16)
                        .foregroundStyle(FigmaColor.backText)
                    Text("Regresar")
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(FigmaColor.backText)
                }
                .padding(.horizontal, 16)
                .frame(minWidth: Metrics.buttonMinWidth, minHeight: Metrics.buttonHeight)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(FigmaColor.backBorder, lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 0)
            }
            .buttonStyle(.plain)

            Spacer(minLength: 24)

            Button(action: onNext) {
                Text(primaryButtonTitle)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.background)
                    .padding(.horizontal, 16)
                    .frame(minWidth: Metrics.buttonMinWidth, minHeight: Metrics.buttonHeight)
                    .background(canContinue ? FigmaColor.primaryButton : FigmaColor.primaryButton.opacity(0.35))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .buttonStyle(.plain)
            .disabled(!canContinue)
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 64)
    }

    @ViewBuilder
    private func catalogIcon(_ name: String, size: CGFloat) -> some View {
        if UIImage(named: name) != nil {
            Image(name)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: size, height: size)
        } else {
            Image(systemName: "chevron.left")
                .font(.system(size: size * 0.75, weight: .semibold))
        }
    }
}
