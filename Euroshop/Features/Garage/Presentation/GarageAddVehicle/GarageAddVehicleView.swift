import SwiftUI
import UIKit
import DesignSystem

/// Garage flow — add vehicle by plate (Figma "Añadir Carro", screen 4).
struct GarageAddVehicleView: View {
    @State private var viewModel: GarageAddVehicleViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @Environment(AppRouter.self) private var router

    init(viewModel: GarageAddVehicleViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let iconPlate = "GarageIconPlate"
        static let headerAvatar = "HomeDashboardHeaderAvatar"
    }

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let backSize: CGFloat = 44
        static let fieldHeight: CGFloat = 56
        static let buttonHeight: CGFloat = 52
        static let buttonRadius: CGFloat = 16
    }

    private enum FigmaColor {
        static let title = Color(hex: "#404649")
        static let fieldBorder = Color(hex: "#D6D9DD")
    }

    var body: some View {
        ZStack(alignment: .top) {
            theme.colors.background
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {
                Text("Añadir Carro")
                    .font(theme.typography.title1)
                    .foregroundStyle(FigmaColor.title)
                    .padding(.top, 56 + theme.spacing.lg)

                plateField

                Spacer(minLength: theme.spacing.md)

                addButton
            }
            .padding(.horizontal, Metrics.hPad)
            .padding(.bottom, theme.spacing.xl)

            navBar
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var navBar: some View {
        HStack {
            Button { dismiss() } label: {
                Image(Asset.iconBack)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(theme.colors.textPrimary)
                    .frame(width: Metrics.backSize, height: Metrics.backSize)
                    .background(theme.colors.surface)
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Volver")

            Spacer()

            Text("Garage")
                .font(theme.typography.title2)
                .foregroundStyle(theme.colors.textPrimary)

            Spacer()

            headerAvatar
        }
        .padding(.horizontal, Metrics.hPad)
        .padding(.top, 8)
    }

    @ViewBuilder
    private var headerAvatar: some View {
        Group {
            if UIImage(named: Asset.headerAvatar) != nil {
                Image(Asset.headerAvatar)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
            } else {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(theme.colors.grey.darkest)
            }
        }
        .accessibilityLabel("Perfil")
    }

    private var plateField: some View {
        HStack(spacing: 14) {
            plateFieldIcon
                .frame(width: 20, height: 20)

            ZStack(alignment: .leading) {
                if viewModel.plate.isEmpty {
                    Text("Placa del Vehículo")
                        .font(theme.typography.input)
                        .foregroundStyle(theme.colors.grey.darkest)
                }
                TextField("", text: $viewModel.plate)
                    .font(theme.typography.input)
                    .foregroundStyle(theme.colors.textPrimary)
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
            }
        }
        .frame(height: Metrics.fieldHeight)
        .padding(.horizontal, 16)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(FigmaColor.fieldBorder, lineWidth: 1)
        )
    }

    @ViewBuilder
    private var plateFieldIcon: some View {
        if UIImage(named: Asset.iconPlate) != nil {
            Image(Asset.iconPlate)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .foregroundStyle(theme.colors.dark.base)
        } else if UIImage(named: "GarageIconExchange") != nil {
            Image("GarageIconExchange")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .foregroundStyle(theme.colors.dark.base)
        } else {
            Image(systemName: "arrow.triangle.2.circlepath")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(theme.colors.dark.base)
        }
    }

    private var addButton: some View {
        Button {
            Task { await performSubmit() }
        } label: {
            Group {
                if viewModel.isSubmitting {
                    ProgressView()
                        .tint(theme.colors.textOnPrimary)
                } else {
                    Text("Agregar auto")
                        .font(theme.typography.button)
                        .fontWeight(.medium)
                }
            }
            .foregroundStyle(theme.colors.textOnPrimary)
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.buttonHeight)
            .background(viewModel.canSubmit ? theme.colors.textPrimary : theme.colors.textPrimary.opacity(0.4))
            .clipShape(RoundedRectangle(cornerRadius: Metrics.buttonRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.canSubmit)
        .accessibilityLabel("Agregar auto")
    }

    private func performSubmit() async {
        guard viewModel.canSubmit else { return }
        do {
            let vehicle = try await viewModel.submit()
            router.push(.garageAddVehicleSuccess(vehicleId: vehicle.id))
        } catch {
            // Mock path does not throw; API errors can surface here later.
        }
    }
}
