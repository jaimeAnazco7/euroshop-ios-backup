import SwiftUI
import UIKit
import DesignSystem

/// Appointment detail — Figma "Detalle de Cita" (history flow screen 2).
struct AppointmentHistoryDetailView: View {
    @State private var viewModel: AppointmentHistoryDetailViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentHistoryDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let iconSummaryCalendar = "AppointmentHistoryIconCalendar"
        static let iconConfirm = "AppointmentHistoryIconConfirm"
        static let iconReschedule = "AppointmentHistoryIconReschedule"
        static let iconCancel = "AppointmentHistoryIconCancel"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let summaryBackground = Color(hex: "#F6F6F6")
        static let summaryBorder = Color(hex: "#CACACA")
        static let summaryIconCircle = Color(hex: "#2E2E2E")
        static let numberText = Color(hex: "#101828")
        static let badgeBackground = Color(hex: "#8C8C8C")
        static let badgeText = Color(hex: "#002055")
        static let sectionTitle = Color(hex: "#404649")
        static let labelText = Color(hex: "#6A7282")
        static let valueText = Color(hex: "#101828")
        static let sectionBorder = Color(hex: "#DDE2E5")
        static let confirmButton = Color(hex: "#2B7FFF")
        static let rescheduleButton = Color(hex: "#101828")
        static let cancelBorder = Color(hex: "#FFA2A2")
        static let cancelText = Color(hex: "#E7000B")
    }

    private enum Copy {
        static let screenTitle = "Detalle de Cita"
        static let numberLabel = "Número de Cita"
        static let vehicleSection = "Información del Vehículo"
        static let appointmentSection = "Detalles de la Cita"
        static let confirm = "Confirmar"
        static let reschedule = "Reprogramar"
        static let cancel = "Cancelar Cita"
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 44
        static let cardRadius: CGFloat = 14
        static let actionHeight: CGFloat = 48
        static let actionRadius: CGFloat = 14
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    topBar
                    Text(Copy.screenTitle)
                        .font(.custom(TypographyTokens.FontName.din2014Regular, size: 36))
                        .fontWeight(.bold)
                        .foregroundStyle(FigmaColor.title)
                        .padding(.leading, 6)
                    Button {
                        openExpandedDetail()
                    } label: {
                        summaryCard
                    }
                    .buttonStyle(.plain)
                    .accessibilityHint("Ver detalle completo de la cita")
                    infoSection(
                        title: Copy.vehicleSection,
                        rows: [
                            ("Marca:", viewModel.detail.brand),
                            ("Familia:", viewModel.detail.family),
                            ("Modelo:", viewModel.detail.model),
                            ("Placa:", viewModel.detail.plateMasked),
                            ("VIN:", viewModel.detail.vinMasked),
                        ]
                    )
                    infoSection(
                        title: Copy.appointmentSection,
                        rows: [
                            ("Fecha:", viewModel.detail.dateLabel),
                            ("Hora:", viewModel.detail.timeLabel),
                        ]
                    )
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.bottom, 160)
            }
            .scrollIndicators(.hidden)

            footerActions
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    private func openExpandedDetail() {
        router.push(.appointmentHistoryDetailExpanded(detail: viewModel.detail))
    }

    private var topBar: some View {
        HStack {
            Button { dismiss() } label: {
                catalogIcon(Asset.iconBack, size: 20)
                    .foregroundStyle(theme.colors.textPrimary)
                    .frame(width: Metrics.backSize, height: Metrics.backSize)
                    .background(theme.colors.surface)
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 1)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Volver")
            Spacer()
        }
    }

    private var summaryCard: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(FigmaColor.summaryIconCircle)
                    .frame(width: 36, height: 36)
                catalogIcon(Asset.iconSummaryCalendar, size: 20)
                    .foregroundStyle(theme.colors.background)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(Copy.numberLabel)
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                    .foregroundStyle(FigmaColor.labelText)
                Text(viewModel.detail.appointmentNumber)
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                    .foregroundStyle(FigmaColor.numberText)
            }
            Spacer(minLength: 8)
            Text(viewModel.detail.workflowStatus)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 12))
                .foregroundStyle(FigmaColor.badgeText)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(FigmaColor.badgeBackground.opacity(0.35))
                .clipShape(Capsule())
        }
        .padding(16)
        .background(FigmaColor.summaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
                .stroke(FigmaColor.summaryBorder, lineWidth: 1)
        )
    }

    private func infoSection(title: String, rows: [(String, String)]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.sectionTitle)
            ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
                detailRow(label: row.0, value: row.1)
                if index == 2 && rows.count > 3 {
                    Divider().background(FigmaColor.sectionBorder)
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
                .stroke(FigmaColor.sectionBorder, lineWidth: 1)
        )
    }

    private func detailRow(label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .foregroundStyle(FigmaColor.labelText)
            Spacer(minLength: 8)
            Text(value)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .foregroundStyle(FigmaColor.valueText)
                .multilineTextAlignment(.trailing)
        }
    }

    private var footerActions: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                actionButton(
                    title: Copy.confirm,
                    icon: Asset.iconConfirm,
                    background: FigmaColor.confirmButton,
                    foreground: theme.colors.background,
                    border: nil,
                    action: { viewModel.confirmAppointment() }
                )
                actionButton(
                    title: Copy.reschedule,
                    icon: Asset.iconReschedule,
                    background: FigmaColor.rescheduleButton,
                    foreground: theme.colors.background,
                    border: nil,
                    action: { viewModel.rescheduleAppointment() }
                )
            }
            Button {
                viewModel.cancelAppointment()
            } label: {
                HStack(spacing: 8) {
                    catalogIcon(Asset.iconCancel, size: 18)
                        .foregroundStyle(FigmaColor.cancelText)
                    Text(Copy.cancel)
                        .font(theme.typography.bodyMedium)
                        .foregroundStyle(FigmaColor.cancelText)
                }
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.actionHeight)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.actionRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: Metrics.actionRadius, style: .continuous)
                        .stroke(FigmaColor.cancelBorder, lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.bottom, 24)
        .background(theme.colors.background)
    }

    private func actionButton(
        title: String,
        icon: String,
        background: Color,
        foreground: Color,
        border: Color?,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 8) {
                catalogIcon(icon, size: 18)
                    .foregroundStyle(foreground)
                Text(title)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(foreground)
            }
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.actionHeight)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.actionRadius, style: .continuous))
            .overlay {
                if let border {
                    RoundedRectangle(cornerRadius: Metrics.actionRadius, style: .continuous)
                        .stroke(border, lineWidth: 1)
                }
            }
        }
        .buttonStyle(.plain)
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
            Image(systemName: "circle")
                .font(.system(size: size * 0.7))
        }
    }
}

#Preview {
    NavigationStack {
        AppointmentHistoryDetailView(viewModel: .make(detail: .figmaMock))
            .applyTheme(.euroshop)
    }
}
