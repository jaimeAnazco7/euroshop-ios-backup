import SwiftUI
import UIKit
import DesignSystem

/// Appointment booking summary — Figma "Agendar Cita - Resumen" (no wizard progress bar).
struct AppointmentBookingSummaryView: View {
    @State private var viewModel: AppointmentBookingSummaryViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentBookingSummaryViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "WorkshopsIconBack"
        static let workshopLogo = "euroshop_logo"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
        static let rowText = Color(hex: "#404649")
        static let legalText = Color(hex: "#B1B1B1")
        static let primaryButton = Color(hex: "#000000")
    }

    private enum Copy {
        static let screenTitle = "Resumen de Cita"
        static let subtitle = "Lorem ipsum dolor sit amet consectetur."
        static let labelDate = "Seleccione una fecha:"
        static let labelTime = "Seleccione una hora:"
        static let labelAdvisor = "Seleccione nuestro asesor:"
        static let primaryAction = "Agendar Cita"
        static let legalNotice =
            "Responsable: Euroshop S.A.\n"
            + "Finalidad: solicitar cita previa para los servicios ofrecidos por la web\n"
            + "Derechos: puede ejercitar su derecho de acceso, rectificación, supresión y otros, "
            + "tal como aparece en la información ampliada que puede conocer visitando "
            + "nuestra política de privacidad"
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let contentTopPad: CGFloat = 15
        static let backButtonSize: CGFloat = 60
        static let workshopLogoSize: CGFloat = 85
        static let primaryButtonHeight: CGFloat = 47
        static let primaryButtonRadius: CGFloat = 12
        static let footerBottomPad: CGFloat = 64
        static let footerHPad: CGFloat = 24
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    backButton
                    titleBlock
                    workshopBlock
                    summaryRows
                    legalBlock
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, Metrics.contentTopPad)
                .padding(.bottom, 120)
            }
            .scrollIndicators(.hidden)

            primaryActionButton
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    private func confirmAndShowSuccess() {
        guard viewModel.canConfirm else { return }
        viewModel.confirmAppointment()
        router.push(.appointmentBookingSuccess)
    }

    private var backButton: some View {
        Button {
            dismiss()
        } label: {
            catalogIcon(Asset.iconBack, size: 24)
                .rotationEffect(.degrees(180))
                .foregroundStyle(theme.colors.textPrimary)
                .frame(width: Metrics.backButtonSize, height: Metrics.backButtonSize)
                .background(theme.colors.surface)
                .clipShape(Circle())
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Volver")
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(Copy.screenTitle)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 36))
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .fixedSize(horizontal: false, vertical: true)

            Text(Copy.subtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.leading, 6)
    }

    private var workshopBlock: some View {
        VStack(spacing: 12) {
            workshopLogo
            Text(viewModel.workshopName)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 20))
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)
            Text(viewModel.workshopAddress)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                .foregroundStyle(FigmaColor.title)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
    }

    private var workshopLogo: some View {
        ZStack {
            Circle()
                .fill(Color.black)
                .frame(width: Metrics.workshopLogoSize, height: Metrics.workshopLogoSize)
            if UIImage(named: Asset.workshopLogo) != nil {
                Image(Asset.workshopLogo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 48, height: 48)
            }
        }
    }

    private var summaryRows: some View {
        VStack(alignment: .leading, spacing: 20) {
            summaryRow(label: Copy.labelDate, value: viewModel.dateLabel)
            summaryRow(label: Copy.labelTime, value: viewModel.timeLabel)
            summaryRow(label: Copy.labelAdvisor, value: viewModel.advisorName)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 8)
    }

    private func summaryRow(label: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Text(label)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .foregroundStyle(FigmaColor.rowText)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text(value)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .foregroundStyle(FigmaColor.rowText)
                .multilineTextAlignment(.trailing)
        }
    }

    private var legalBlock: some View {
        Text(Copy.legalNotice)
            .font(.custom(TypographyTokens.FontName.din2014Regular, size: 12))
            .foregroundStyle(FigmaColor.legalText)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.top, 8)
    }

    private var primaryActionButton: some View {
        Button {
            confirmAndShowSuccess()
        } label: {
            Text(Copy.primaryAction)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.background)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.primaryButtonHeight)
                .background(viewModel.canConfirm ? FigmaColor.primaryButton : FigmaColor.primaryButton.opacity(0.35))
                .clipShape(RoundedRectangle(cornerRadius: Metrics.primaryButtonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.canConfirm)
        .padding(.horizontal, Metrics.footerHPad)
        .padding(.bottom, Metrics.footerBottomPad)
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
                .font(.system(size: size * 0.7, weight: .semibold))
        }
    }
}

#Preview {
    NavigationStack {
        AppointmentBookingSummaryView(
            viewModel: .make(
                draft: AppointmentBookingDraft(
                    workshop: AppointmentWorkshopSnapshot(
                        id: "surquillo",
                        name: "Euroshop Surquillo",
                        address: "Av. Domingo Orué 973 Surquillo, Lima"
                    ),
                    selectedAdvisorId: "josue-cordova",
                    selectedAdvisorName: "Josué Cordova",
                    selectedDay: AppointmentDaySelection(year: 2026, month: 4, day: 8),
                    selectedTimeLabel: "14:00"
                )
            )
        )
        .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
