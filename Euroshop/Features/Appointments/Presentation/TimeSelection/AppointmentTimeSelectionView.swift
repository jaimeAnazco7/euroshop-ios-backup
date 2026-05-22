import SwiftUI
import UIKit
import DesignSystem

/// Appointment booking step 3 of 3 — Figma "Agendar Cita - 3" (time selection).
struct AppointmentTimeSelectionView: View {
    @State private var viewModel: AppointmentTimeSelectionViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentTimeSelectionViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "WorkshopsIconBack"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
        static let slotText = Color(hex: "#8F9BB3")
        static let slotTextSelected = Color(hex: "#242930")
        static let slotBorder = Color(hex: "#EDF1F7")
        static let slotBorderSelected = Color(hex: "#242930")
    }

    private enum Copy {
        static let stepLabel = "Paso 03 de 03"
        static let title = "Escoge la hora"
        static let subtitle = "Lorem ipsum dolor sit amet consectetur."
        static let primaryAction = "Agendar Cita"
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let contentTopPad: CGFloat = 15
        static let backButtonSize: CGFloat = 60
        static let slotHeight: CGFloat = 48
        static let slotRadius: CGFloat = 8
        static let gridSpacing: CGFloat = 16
    }

    private let gridColumns = Array(
        repeating: GridItem(.flexible(), spacing: Metrics.gridSpacing),
        count: 3
    )

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    backButton
                    AppointmentBookingProgressHeader(
                        currentStep: 3,
                        totalSteps: 3,
                        stepLabel: Copy.stepLabel
                    )

                    titleBlock

                    if viewModel.timeSlots.isEmpty {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
                    } else {
                        timeSlotGrid
                    }
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, Metrics.contentTopPad)
                .padding(.bottom, 140)
            }
            .scrollIndicators(.hidden)

            AppointmentBookingFooter(
                canContinue: viewModel.canContinue,
                primaryButtonTitle: Copy.primaryAction,
                onBack: { dismiss() },
                onNext: { openSummary() }
            )
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
    }

    private func openSummary() {
        guard viewModel.canContinue else { return }
        viewModel.confirmBooking()
        router.push(.appointmentBookingSummary(draft: viewModel.draft))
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
            Text(Copy.title)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 36))
                .foregroundStyle(FigmaColor.title)
                .fixedSize(horizontal: false, vertical: true)

            Text(Copy.subtitle)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(FigmaColor.subtitle)
        }
        .padding(.leading, 6)
    }

    private var timeSlotGrid: some View {
        LazyVGrid(columns: gridColumns, spacing: Metrics.gridSpacing) {
            ForEach(viewModel.timeSlots, id: \.self) { slot in
                timeSlotButton(slot)
            }
        }
    }

    private func timeSlotButton(_ label: String) -> some View {
        let isSelected = viewModel.selectedTimeLabel == label
        return Button {
            viewModel.selectTime(label)
        } label: {
            Text(label)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 18))
                .foregroundStyle(isSelected ? FigmaColor.slotTextSelected : FigmaColor.slotText)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.slotHeight)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.slotRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: Metrics.slotRadius, style: .continuous)
                        .stroke(
                            isSelected ? FigmaColor.slotBorderSelected : FigmaColor.slotBorder,
                            lineWidth: 1
                        )
                )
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
            Image(systemName: "chevron.left")
                .font(.system(size: size * 0.7, weight: .semibold))
        }
    }
}

#Preview {
    NavigationStack {
        AppointmentTimeSelectionView(
            viewModel: .make(
                draft: AppointmentBookingDraft(
                    workshop: AppointmentWorkshopSnapshot(
                        id: "surquillo",
                        name: "Euroshop Surquillo",
                        address: "Jr. Bolivar Av Jesus Ssacpoo  1234. Lt G2"
                    ),
                    selectedAdvisorId: "josue-cordova",
                    selectedAdvisorName: "Josue Cordova",
                    selectedDay: .figmaDefault,
                    selectedTimeLabel: nil
                )
            )
        )
        .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
