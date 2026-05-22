import SwiftUI
import UIKit
import DesignSystem

/// Appointment detail expanded — Figma "Detalles Cita detallado" (history flow screen 3).
struct AppointmentHistoryDetailExpandedView: View {
    @State private var viewModel: AppointmentHistoryDetailExpandedViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: AppointmentHistoryDetailExpandedViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let iconSummaryCalendar = "AppointmentHistoryIconCalendar"
        static let iconChevron = "AppointmentHistoryIconChevronDown"
        static let iconImportantNote = "AppointmentHistoryIconImportantNoteBell"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let summaryBackground = Color(hex: "#F6F6F6")
        static let summaryBorder = Color(hex: "#CACACA")
        static let summaryIconCircle = Color(hex: "#2E2E2E")
        static let numberText = Color(hex: "#101828")
        static let badgeBackground = Color(hex: "#DBEAFE")
        static let badgeText = Color(hex: "#002055")
        static let sectionTitle = Color(hex: "#101828")
        static let labelText = Color(hex: "#6A7282")
        static let valueText = Color(hex: "#101828")
        static let sectionBorder = Color(hex: "#DDE2E5")
        static let accordionBackground = Color(hex: "#F9FAFB")
        static let accordionTitle = Color(hex: "#101828")
        static let chevron = Color(hex: "#99A1AF")
        static let timelineDot = Color(hex: "#2B7FFF")
        static let timelineLine = Color(hex: "#DBEAFE")
        static let timelineCardBackground = Color(hex: "#EFF6FF")
        static let timelineCardBorder = Color(hex: "#DBEAFE")
        static let timelineStatus = Color(hex: "#101828")
        static let timelineDate = Color(hex: "#4A5565")
        static let noteBackground = Color(hex: "#FFFBEB")
        static let noteBorder = Color(hex: "#FEE685")
        static let noteIconCircle = Color(hex: "#FE9A00")
        static let noteTitle = Color(hex: "#101828")
        static let noteBody = Color(hex: "#364153")
    }

    private enum Copy {
        static let screenTitle = "Detalle de Cita"
        static let numberLabel = "Número de Cita"
        static let vehicleSection = "Información del Vehículo"
        static let appointmentSection = "Detalles de la Cita"
        static let serviceStatusSection = "Estado del Servicio"
        static let importantNoteTitle = "Nota Importante"
        static let importantNoteBody =
            "La cita puede ser reprogramada o cancelada siempre y cuando no se haya iniciado el proceso del servicio."
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 44
        static let cardRadius: CGFloat = 14
        static let accordionRadius: CGFloat = 14
        static let timelineCardRadius: CGFloat = 10
        static let noteRadius: CGFloat = 16
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                topBar
                Text(Copy.screenTitle)
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 36))
                    .fontWeight(.bold)
                    .foregroundStyle(FigmaColor.title)
                    .padding(.leading, 6)
                summaryCard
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
                        ("Taller:", viewModel.detail.locationLabel),
                        ("Asesor:", viewModel.detail.advisorName),
                    ]
                )
                ForEach(AppointmentHistoryDetailAccordion.allCases, id: \.self) { section in
                    accordionRow(section)
                }
                serviceStatusSection
                importantNoteCard
            }
            .padding(.horizontal, Metrics.hPad)
            .padding(.bottom, 32)
        }
        .scrollIndicators(.hidden)
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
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
                .background(FigmaColor.badgeBackground)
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
                if index < rows.count - 1 {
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

    private func accordionRow(_ section: AppointmentHistoryDetailAccordion) -> some View {
        VStack(spacing: 0) {
            Button {
                viewModel.toggleSection(section)
            } label: {
                HStack {
                    Text(section.title)
                        .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                        .foregroundStyle(FigmaColor.accordionTitle)
                        .multilineTextAlignment(.leading)
                    Spacer(minLength: 8)
                    catalogIcon(Asset.iconChevron, size: 20)
                        .foregroundStyle(FigmaColor.chevron)
                        .rotationEffect(.degrees(viewModel.isExpanded(section) ? 180 : 0))
                }
                .padding(.horizontal, 16)
                .frame(height: 48)
            }
            .buttonStyle(.plain)

            if viewModel.isExpanded(section) {
                Text(viewModel.bodyText(for: section))
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                    .foregroundStyle(FigmaColor.labelText)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 12)
            }
        }
        .background(FigmaColor.accordionBackground)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.accordionRadius, style: .continuous))
    }

    private var serviceStatusSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(Copy.serviceStatusSection)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 20))
                .foregroundStyle(FigmaColor.sectionTitle)
            HStack(alignment: .top, spacing: 12) {
                VStack(spacing: 0) {
                    Circle()
                        .fill(FigmaColor.timelineDot)
                        .frame(width: 12, height: 12)
                    Rectangle()
                        .fill(FigmaColor.timelineLine)
                        .frame(width: 2, height: 48)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.detail.workflowStatus)
                        .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                        .fontWeight(.bold)
                        .foregroundStyle(FigmaColor.timelineStatus)
                    Text(viewModel.detail.statusTimelineLabel)
                        .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                        .foregroundStyle(FigmaColor.timelineDate)
                }
                .padding(13)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(FigmaColor.timelineCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.timelineCardRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: Metrics.timelineCardRadius, style: .continuous)
                        .stroke(FigmaColor.timelineCardBorder, lineWidth: 1)
                )
            }
        }
        .padding(.horizontal, 9)
    }

    private var importantNoteCard: some View {
        HStack(alignment: .top, spacing: 12) {
            ZStack {
                Circle()
                    .fill(FigmaColor.noteIconCircle)
                    .frame(width: 28, height: 28)
                catalogIcon(Asset.iconImportantNote, size: 16)
                    .foregroundStyle(theme.colors.background)
            }
            VStack(alignment: .leading, spacing: 8) {
                Text(Copy.importantNoteTitle)
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                    .foregroundStyle(FigmaColor.noteTitle)
                Text(Copy.importantNoteBody)
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                    .foregroundStyle(FigmaColor.noteBody)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(21)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaColor.noteBackground)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.noteRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.noteRadius, style: .continuous)
                .stroke(FigmaColor.noteBorder, lineWidth: 1)
        )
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

extension AppointmentHistoryDetailAccordion {
    var title: String {
        switch self {
        case .preventiveService:
            "Detalle del Servicio Preventivo"
        case .otherServices:
            "Detalle de Otros Servicios"
        case .legal:
            "Legales"
        }
    }
}

#Preview {
    NavigationStack {
        AppointmentHistoryDetailExpandedView(viewModel: .make(detail: .figmaMock))
            .applyTheme(.euroshop)
    }
}
