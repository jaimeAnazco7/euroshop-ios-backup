import SwiftUI
import UIKit
import DesignSystem

/// Appointment booking step 1 of 3 — Figma "Agendar Cita - 01" (advisor selection).
struct AppointmentAdvisorSelectionView: View {
    @State private var viewModel: AppointmentAdvisorSelectionViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: AppointmentAdvisorSelectionViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "WorkshopsIconBack"
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let subtitle = Color(hex: "#525252")
        static let advisorName = Color(hex: "#404649")
        static let advisorRole = Color(hex: "#8F9BB3")
        static let cardBorder = Color(hex: "#EDF1F7")
        static let cardBorderSelected = Color(hex: "#0C0E10")
    }

    private enum Copy {
        static let stepLabel = "Paso 01 de 03"
        static let title = "¿Quién te atenderá?"
        static let subtitle = "Lorem ipsum dolor sit amet consectetur."
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let contentTopPad: CGFloat = 15
        static let backButtonSize: CGFloat = 60
        static let avatarSize: CGFloat = 64
        static let cardRadius: CGFloat = 8
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    backButton
                    AppointmentBookingProgressHeader(
                        currentStep: 1,
                        totalSteps: 3,
                        stepLabel: Copy.stepLabel
                    )

                    titleBlock

                    if viewModel.isLoaded {
                        advisorList
                    } else {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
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
                onNext: { openDateSelection() }
            )
        }
        .background(theme.colors.background)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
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

    private var advisorList: some View {
        VStack(spacing: 12) {
            ForEach(viewModel.advisors) { advisor in
                advisorCard(advisor)
            }
        }
    }

    private func advisorCard(_ advisor: AppointmentAdvisor) -> some View {
        let isSelected = viewModel.selectedAdvisorId == advisor.id
        return Button {
            viewModel.selectAdvisor(advisor)
        } label: {
            HStack(spacing: 12) {
                advisorAvatar(advisor)
                VStack(alignment: .leading, spacing: 4) {
                    Text(advisor.name)
                        .font(.custom(TypographyTokens.FontName.din2014Regular, size: 18))
                        .foregroundStyle(FigmaColor.advisorName)
                    Text(advisor.role)
                        .font(.custom(TypographyTokens.FontName.din2014Regular, size: 18))
                        .foregroundStyle(FigmaColor.advisorRole)
                }
                Spacer(minLength: 0)
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 13)
            .background(theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
                    .stroke(
                        isSelected ? FigmaColor.cardBorderSelected : FigmaColor.cardBorder,
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 0)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func advisorAvatar(_ advisor: AppointmentAdvisor) -> some View {
        if UIImage(named: advisor.avatarAssetName) != nil {
            Image(advisor.avatarAssetName)
                .resizable()
                .scaledToFill()
                .frame(width: Metrics.avatarSize, height: Metrics.avatarSize)
                .clipShape(Circle())
        } else {
            Circle()
                .fill(FigmaColor.cardBorder)
                .frame(width: Metrics.avatarSize, height: Metrics.avatarSize)
                .overlay {
                    Text(advisor.name.prefix(1))
                        .font(theme.typography.title2)
                        .foregroundStyle(FigmaColor.advisorName)
                }
        }
    }

    private func openDateSelection() {
        guard let advisorId = viewModel.selectedAdvisorId,
              let advisor = viewModel.advisors.first(where: { $0.id == advisorId })
        else { return }

        let draft = AppointmentBookingDraft(
            workshop: viewModel.workshop,
            selectedAdvisorId: advisor.id,
            selectedAdvisorName: advisor.name,
            selectedDay: nil
        )
        router.push(.appointmentBookingDate(draft: draft))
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
        AppointmentAdvisorSelectionView(
            viewModel: .make(
                workshop: AppointmentWorkshopSnapshot(
                    id: "surquillo",
                    name: "Euroshop Surquillo",
                    address: "Jr. Bolivar Av Jesus Ssacpoo  1234. Lt G2"
                )
            )
        )
        .applyTheme(.euroshop)
    }
    .environment(AppRouter())
}
