import SwiftUI
import UIKit
import DesignSystem

private enum GarageVehiclePickerMetrics {
    static let rowPadding: CGFloat = 12
    static let thumbWidth: CGFloat = 80
    static let thumbHeight: CGFloat = 48
    static let selectionMarkSize: CGFloat = 20
}

/// Bottom sheet — vehicle list ("Listado de autos" / Cambiar vehículo) in the Garage flow.
struct GarageVehiclePickerSheet: View {
    @Bindable var viewModel: GarageGeneralInfoViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss
    @State private var vehicles: [Vehicle] = []

    private enum Metrics {
        static let horizontalPadding: CGFloat = 24
        static let rowSpacing: CGFloat = 12
        static let closeSize: CGFloat = 32
    }

    /// Figma sheet colors (L-06).
    private enum FigmaColor {
        static let selectedRow = Color(hex: "#E9E9E9")
        static let subtitle = Color(hex: "#898D9E")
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
                        GarageVehiclePickerRow(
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
        .task { vehicles = await viewModel.vehiclesForPicker() }
        .onAppear {
            if viewModel.pendingVehicleId == nil {
                viewModel.pendingVehicleId = viewModel.overview?.vehicle.id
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
        if UIImage(named: "GaragePickerIconClose") != nil {
            Image("GaragePickerIconClose")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 14, height: 14)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(width: Metrics.closeSize, height: Metrics.closeSize)
                .background(FigmaColor.selectedRow)
                .clipShape(Circle())
        } else {
            Image(systemName: "xmark")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(theme.colors.grey.darkest)
                .frame(width: Metrics.closeSize, height: Metrics.closeSize)
                .background(theme.colors.surfaceVariant)
                .clipShape(Circle())
        }
    }

    private var confirmButton: some View {
        Button {
            Task { await viewModel.confirmVehicleChange() }
        } label: {
            Text("Confirmar cambio")
                .font(theme.typography.button)
                .foregroundStyle(theme.colors.textOnPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(theme.colors.textPrimary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Row

private struct GarageVehiclePickerRow: View {
    let vehicle: Vehicle
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.theme) private var theme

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
                        .font(theme.typography.bodyLarge)
                        .fontWeight(.semibold)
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
            .padding(GarageVehiclePickerMetrics.rowPadding)
            .background(isSelected ? FigmaColor.selectedRow : theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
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
        .frame(
            width: GarageVehiclePickerMetrics.thumbWidth,
            height: GarageVehiclePickerMetrics.thumbHeight
        )
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    @ViewBuilder
    private var selectionMark: some View {
        ZStack {
            if isSelected {
                Circle()
                    .fill(theme.colors.textPrimary)
                    .frame(
                        width: GarageVehiclePickerMetrics.selectionMarkSize,
                        height: GarageVehiclePickerMetrics.selectionMarkSize
                    )
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(theme.colors.textOnPrimary)
            } else {
                Circle()
                    .stroke(theme.colors.border, lineWidth: 1.5)
                    .frame(
                        width: GarageVehiclePickerMetrics.selectionMarkSize,
                        height: GarageVehiclePickerMetrics.selectionMarkSize
                    )
            }
        }
    }
}
