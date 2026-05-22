import SwiftUI
import UIKit
import DesignSystem

/// Appointment booked successfully — Figma "Agendar Cita - Éxito".
struct AppointmentBookingSuccessView: View {
    @State private var viewModel: AppointmentBookingSuccessViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentBookingSuccessViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let successCheck = "AppointmentBookingIconSuccessCheck"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let subtitle = Color(hex: "#404649")
        static let primaryButton = Color(hex: "#000000")
    }

    private enum Copy {
        static let title = "Agendada con Éxito"
        static let subtitle =
            "Lorem ipsum dolor sit amet consectetur. Diam donec fames non arcu suspendisse diam amet."
        static let primaryAction = "Ir a mis citas"
    }

    private enum Metrics {
        static let iconSize: CGFloat = 100
        static let contentSpacing: CGFloat = 10
        static let buttonHeight: CGFloat = 47
        static let buttonRadius: CGFloat = 12
        static let buttonHPad: CGFloat = 16
        static let subtitleMaxWidth: CGFloat = 340
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 0)
            contentStack
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private var contentStack: some View {
        VStack(spacing: Metrics.contentSpacing) {
            successIcon
            Text(Copy.title)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 36))
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)
            Text(Copy.subtitle)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                .foregroundStyle(FigmaColor.subtitle)
                .multilineTextAlignment(.center)
                .frame(maxWidth: Metrics.subtitleMaxWidth)
            primaryActionButton
                .padding(.top, 14)
        }
        .frame(maxWidth: .infinity)
    }

    private var successIcon: some View {
        Group {
            if UIImage(named: Asset.successCheck) != nil {
                Image(Asset.successCheck)
                    .resizable()
                    .scaledToFit()
                    .frame(width: Metrics.iconSize, height: Metrics.iconSize)
            } else {
                ZStack {
                    Circle()
                        .stroke(FigmaColor.primaryButton, lineWidth: 3)
                        .frame(width: Metrics.iconSize, height: Metrics.iconSize)
                    Image(systemName: "checkmark")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundStyle(FigmaColor.primaryButton)
                }
            }
        }
        .padding(.bottom, 14)
    }

    private var primaryActionButton: some View {
        Button {
            viewModel.goToMyAppointments()
            router.popToRoot()
            router.push(.appointments)
        } label: {
            Text(Copy.primaryAction)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.background)
                .padding(.horizontal, Metrics.buttonHPad)
                .frame(minHeight: Metrics.buttonHeight)
                .background(FigmaColor.primaryButton)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        AppointmentBookingSuccessView(viewModel: .make())
            .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
