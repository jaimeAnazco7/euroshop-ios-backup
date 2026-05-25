import SwiftUI
import DesignSystem

/// Bottom sheet to pick the active vehicle (HU-010 change-vehicle modal).
struct VehiclePickerSheet: View {
    @Bindable var viewModel: HomeViewModel
    @Environment(\.theme) private var theme

    fileprivate enum Metrics {
        static let horizontalPadding: CGFloat = 24
        static let rowSpacing: CGFloat = 12
        static let rowPadding: CGFloat = 12
        static let thumbWidth: CGFloat = 80
        static let thumbHeight: CGFloat = 48
        static let selectionMarkSize: CGFloat = 22
    }

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.horizontal, Metrics.horizontalPadding)
                .padding(.top, 12)
                .padding(.bottom, 20)

            ScrollView {
                VStack(spacing: Metrics.rowSpacing) {
                    ForEach(viewModel.vehicles) { vehicle in
                        VehicleRow(
                            vehicle: vehicle,
                            isSelected: viewModel.pendingSelection?.id == vehicle.id
                        ) {
                            viewModel.pendingSelection = vehicle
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
        .onAppear {
            if viewModel.pendingSelection == nil {
                viewModel.pendingSelection = viewModel.selectedVehicle
            }
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Cambiar vehículo")
                    .font(theme.typography.title2)
                    .foregroundStyle(theme.colors.textPrimary)
                Text("Selecciona tu vehículo activo")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.grey.darkest)
            }
            Spacer()
            Button {
                viewModel.showingPicker = false
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(theme.colors.grey.darkest)
                    .frame(width: 32, height: 32)
                    .background(theme.colors.surfaceVariant)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Cerrar")
        }
    }

    private var confirmButton: some View {
        Button {
            Task { await viewModel.confirmSelection() }
        } label: {
            Text("Confirmar cambio")
                .font(theme.typography.button)
                .foregroundStyle(theme.colors.background)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(theme.colors.textPrimary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - VehicleRow

private struct VehicleRow: View {
    let vehicle: Vehicle
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.theme) private var theme

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                vehicleThumbnail

                VStack(alignment: .leading, spacing: 2) {
                    Text(vehicle.name)
                        .font(theme.typography.bodyLarge)
                        .fontWeight(.semibold)
                        .foregroundStyle(theme.colors.textPrimary)
                    Text("\(vehicle.year) - \(vehicle.color)")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.grey.darkest)
                    Text(vehicle.plate)
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.grey.darkest)
                }

                Spacer(minLength: 8)

                selectionMark
            }
            .padding(VehiclePickerSheet.Metrics.rowPadding)
            .background(rowBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }

    private var rowBackground: Color {
        isSelected ? theme.colors.surfaceVariant : theme.colors.surface
    }

    @ViewBuilder
    private var selectionMark: some View {
        ZStack {
            if isSelected {
                Circle()
                    .fill(theme.colors.textPrimary)
                    .frame(
                        width: VehiclePickerSheet.Metrics.selectionMarkSize,
                        height: VehiclePickerSheet.Metrics.selectionMarkSize
                    )
                Image(systemName: "checkmark")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(theme.colors.background)
            } else {
                Circle()
                    .stroke(theme.colors.border, lineWidth: 1.5)
                    .frame(
                        width: VehiclePickerSheet.Metrics.selectionMarkSize,
                        height: VehiclePickerSheet.Metrics.selectionMarkSize
                    )
            }
        }
    }

    @ViewBuilder
    private var vehicleThumbnail: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(theme.colors.surfaceVariant)
            if let name = vehicle.thumbnailAssetName, !name.isEmpty {
                Image(name)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "car.side.fill")
                    .foregroundStyle(theme.colors.grey.darkest)
            }
        }
        .frame(
            width: VehiclePickerSheet.Metrics.thumbWidth,
            height: VehiclePickerSheet.Metrics.thumbHeight
        )
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
