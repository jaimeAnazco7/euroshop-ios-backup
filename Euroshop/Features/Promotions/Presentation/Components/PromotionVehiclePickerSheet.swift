import DesignSystem
import SwiftUI
import UIKit

/// Bottom sheet — Figma «Cambiar vehículo» (primer clic en «Todos los vehículos»).
struct PromotionVehiclePickerSheet: View {
    @Bindable var viewModel: PromotionsBenefitsViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @State private var vehicles: [PromotionVehicle] = []

    private enum Asset {
        static let iconClose = "PromotionsPickerIconClose"
    }

    private enum Metrics {
        static let horizontalPadding: CGFloat = 24
        static let rowSpacing: CGFloat = 12
        static let closeSize: CGFloat = 32
        static let confirmHeight: CGFloat = 52
        static let confirmRadius: CGFloat = 16
    }

    private enum FigmaColor {
        static let selectedRow = Color(hex: "#E9E9E9")
        static let subtitle = Color(hex: "#898D9E")
        static let closeBackground = Color(hex: "#E9E9E9")
    }

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.horizontal, Metrics.horizontalPadding)
                .padding(.top, 12)
                .padding(.bottom, 20)

            ScrollView {
                VStack(spacing: Metrics.rowSpacing) {
                    ForEach(vehicles) { vehicle in
                        PromotionVehiclePickerRow(
                            vehicle: vehicle,
                            isSelected: viewModel.pendingVehicleId == vehicle.id
                        ) {
                            viewModel.pendingVehicleId = vehicle.id
                        }
                    }
                }
                .padding(.horizontal, Metrics.horizontalPadding)
                .padding(.bottom, 16)
            }
            .scrollBounceBehavior(.basedOnSize)

            confirmButton
                .padding(.horizontal, Metrics.horizontalPadding)
                .padding(.bottom, 32)
                .padding(.top, 8)
        }
        .background(theme.colors.background)
        .task {
            vehicles = await viewModel.vehiclesForPicker()
            viewModel.prepareVehiclePickerIfNeeded()
            if viewModel.pendingVehicleId == nil {
                viewModel.pendingVehicleId = vehicles.first?.id
            }
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Cambiar vehículo")
                    .font(.custom(TypographyTokens.FontName.din2014Regular, size: 24))
                    .foregroundStyle(theme.colors.textPrimary)
                Text("Selecciona tu vehículo activo")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(FigmaColor.subtitle)
            }
            Spacer(minLength: 8)
            Button {
                viewModel.cancelVehiclePicker()
                dismiss()
            } label: {
                closeButtonLabel
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Cerrar")
        }
    }

    @ViewBuilder
    private var closeButtonLabel: some View {
        if UIImage(named: Asset.iconClose) != nil {
            Image(Asset.iconClose)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 14, height: 14)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(width: Metrics.closeSize, height: Metrics.closeSize)
                .background(FigmaColor.closeBackground)
                .clipShape(Circle())
        } else if UIImage(named: "GaragePickerIconClose") != nil {
            Image("GaragePickerIconClose")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 14, height: 14)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(width: Metrics.closeSize, height: Metrics.closeSize)
                .background(FigmaColor.closeBackground)
                .clipShape(Circle())
        } else {
            Image(systemName: "xmark")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(theme.colors.grey.darkest)
                .frame(width: Metrics.closeSize, height: Metrics.closeSize)
                .background(FigmaColor.closeBackground)
                .clipShape(Circle())
        }
    }

    private var confirmButton: some View {
        Button {
            Task {
                await viewModel.confirmVehiclePicker(vehicles: vehicles)
                dismiss()
            }
        } label: {
            Text("Ver promociones")
                .font(theme.typography.button)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.confirmHeight)
                .background(Color.black)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.confirmRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(viewModel.pendingVehicleId == nil)
    }
}

// MARK: - Row

private struct PromotionVehiclePickerRow: View {
    let vehicle: PromotionVehicle
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.theme) private var theme

    private enum Metrics {
        static let rowPadding: CGFloat = 12
        static let thumbWidth: CGFloat = 80
        static let thumbHeight: CGFloat = 47
        static let selectionMarkSize: CGFloat = 20
    }

    private enum FigmaColor {
        static let selectedRow = Color(hex: "#E9E9E9")
        static let subtitle = Color(hex: "#898D9E")
    }

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                thumbnail
                VStack(alignment: .leading, spacing: 2) {
                    Text(vehicle.name)
                        .font(theme.typography.bodyLarge.weight(.semibold))
                        .foregroundStyle(theme.colors.textPrimary)
                    Text("\(vehicle.year) · \(vehicle.color)")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(FigmaColor.subtitle)
                    Text(vehicle.plate)
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(FigmaColor.subtitle)
                }
                Spacer(minLength: 8)
                selectionMark
            }
            .padding(Metrics.rowPadding)
            .background(isSelected ? FigmaColor.selectedRow : theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(
                color: isSelected ? Color.black.opacity(0.15) : .clear,
                radius: 0,
                x: 0,
                y: 0
            )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }

    @ViewBuilder
    private var thumbnail: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(theme.colors.surfaceVariant)
            if let name = vehicle.thumbnailAssetName, UIImage(named: name) != nil {
                Image(name)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "car.side.fill")
                    .foregroundStyle(theme.colors.grey.darkest)
            }
        }
        .frame(width: Metrics.thumbWidth, height: Metrics.thumbHeight)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    @ViewBuilder
    private var selectionMark: some View {
        ZStack {
            if isSelected {
                Circle()
                    .fill(Color.black)
                    .frame(width: Metrics.selectionMarkSize, height: Metrics.selectionMarkSize)
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.white)
            } else {
                Circle()
                    .stroke(Color.black, lineWidth: 1)
                    .frame(width: Metrics.selectionMarkSize, height: Metrics.selectionMarkSize)
            }
        }
    }
}
