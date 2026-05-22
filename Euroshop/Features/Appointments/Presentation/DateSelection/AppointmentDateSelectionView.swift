import SwiftUI
import UIKit
import DesignSystem

/// Appointment booking step 2 of 3 — Figma "Agendar Cita - 2" (date selection).
struct AppointmentDateSelectionView: View {
    @State private var viewModel: AppointmentDateSelectionViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentDateSelectionViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "WorkshopsIconBack"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
    }

    private enum Copy {
        static let stepLabel = "Paso 02 de 03"
        static let title = "Escoge el dia"
        static let subtitle = "Lorem ipsum dolor sit amet consectetur."
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let contentTopPad: CGFloat = 15
        static let backButtonSize: CGFloat = 60
    }

    var body: some View {
        @Bindable var viewModel = viewModel

        return ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    backButton
                    AppointmentBookingProgressHeader(
                        currentStep: 2,
                        totalSteps: 3,
                        stepLabel: Copy.stepLabel
                    )

                    titleBlock

                    AppointmentBookingCalendarView(
                        displayedMonth: $viewModel.displayedMonth,
                        selectedDay: $viewModel.selectedDay,
                        onPreviousMonth: { viewModel.showPreviousMonth() },
                        onNextMonth: { viewModel.showNextMonth() }
                    )
                    .onChange(of: viewModel.selectedDay) { _, newValue in
                        if let newValue { viewModel.selectDay(newValue) }
                    }
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, Metrics.contentTopPad)
                .padding(.bottom, 140)
            }
            .scrollIndicators(.hidden)

            AppointmentBookingFooter(
                canContinue: viewModel.canContinue,
                onBack: { dismiss() },
                onNext: { openTimeSelection() }
            )
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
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

    private func openTimeSelection() {
        guard viewModel.canContinue else { return }
        var draft = viewModel.draft
        draft.selectedDay = viewModel.selectedDay
        router.push(.appointmentBookingTime(draft: draft))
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
        AppointmentDateSelectionView(
            viewModel: .make(
                draft: AppointmentBookingDraft(
                    workshop: AppointmentWorkshopSnapshot(
                        id: "surquillo",
                        name: "Euroshop Surquillo",
                        address: "Jr. Bolivar Av Jesus Ssacpoo  1234. Lt G2"
                    ),
                    selectedAdvisorId: "josue-cordova",
                    selectedAdvisorName: "Josue Cordova",
                    selectedDay: nil
                )
            )
        )
        .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
