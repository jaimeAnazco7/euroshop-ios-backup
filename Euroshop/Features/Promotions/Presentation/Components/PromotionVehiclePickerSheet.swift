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
        static let closeSize: CGFloat = 32
        static let confirmHeight: CGFloat = 52
    }

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.horizontal, theme.spacing.lg)
                .padding(.top, theme.spacing.sm + theme.spacing.xs)
                .padding(.bottom, 20)

            ScrollView {
                VStack(spacing: theme.spacing.sm + theme.spacing.xs) {
                    ForEach(vehicles) { vehicle in
                        PromotionVehiclePickerRow(
                            vehicle: vehicle,
                            isSelected: viewModel.pendingVehicleId == vehicle.id
                        ) {
                            viewModel.pendingVehicleId = vehicle.id
                        }
                    }
                }
                .padding(.horizontal, theme.spacing.lg)
                .padding(.bottom, theme.spacing.md)
            }
            .scrollBounceBehavior(.basedOnSize)

            confirmButton
                .padding(.horizontal, theme.spacing.lg)
                .padding(.bottom, theme.spacing.xl)
                .padding(.top, theme.spacing.sm)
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
            VStack(alignment: .leading, spacing: theme.spacing.xs) {
                Text("Cambiar vehículo")
                    .font(theme.typography.title2)
                    .foregroundStyle(theme.colors.textPrimary)
                Text("Selecciona tu vehículo activo")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textSecondary)
            }
            Spacer(minLength: theme.spacing.sm)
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

    private var closeButtonLabel: some View {
        Image(Asset.iconClose)
            .resizable()
            .scaledToFit()
            .frame(width: Metrics.closeSize, height: Metrics.closeSize)
            .accessibilityHidden(true)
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
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Metrics.confirmHeight)
                .background(theme.colors.button.base)
                .clipShape(RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous))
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
        static let thumbWidth: CGFloat = 80
        static let thumbHeight: CGFloat = 47
        static let selectionMarkSize: CGFloat = 20
    }

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: theme.spacing.sm + theme.spacing.xs) {
                thumbnail
                VStack(alignment: .leading, spacing: 2) {
                    Text(vehicle.name)
                        .font(theme.typography.bodyLarge.weight(.semibold))
                        .foregroundStyle(theme.colors.textPrimary)
                    Text("\(vehicle.year) · \(vehicle.color)")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.textSecondary)
                    Text(vehicle.plate)
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.textSecondary)
                }
                Spacer(minLength: theme.spacing.sm)
                selectionMark
            }
            .padding(theme.spacing.sm + theme.spacing.xs)
            .background(isSelected ? theme.colors.surfaceVariant : theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous))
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
            RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous)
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
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.lg, style: .continuous))
    }

    @ViewBuilder
    private var selectionMark: some View {
        ZStack {
            if isSelected {
                Circle()
                    .fill(theme.colors.button.base)
                    .frame(width: Metrics.selectionMarkSize, height: Metrics.selectionMarkSize)
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(theme.colors.textOnPrimary)
            } else {
                Circle()
                    .stroke(theme.colors.button.base, lineWidth: 1)
                    .frame(width: Metrics.selectionMarkSize, height: Metrics.selectionMarkSize)
            }
        }
    }
}
