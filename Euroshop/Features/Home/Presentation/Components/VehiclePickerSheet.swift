import SwiftUI
import DesignSystem

struct VehiclePickerSheet: View {
    @Bindable var viewModel: HomeViewModel
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.horizontal, 24)
                .padding(.top, 28)
                .padding(.bottom, 20)

            ScrollView {
                VStack(spacing: 12) {
                    ForEach(viewModel.vehicles) { vehicle in
                        VehicleRow(
                            vehicle: vehicle,
                            isSelected: viewModel.pendingSelection?.id == vehicle.id
                        ) {
                            viewModel.pendingSelection = vehicle
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
            .scrollBounceBehavior(.basedOnSize)

            confirmButton
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
                .padding(.top, 8)
        }
        .background(theme.colors.background)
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
        }
    }

    private var confirmButton: some View {
        Button {
            viewModel.confirmSelection()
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
            HStack(spacing: 16) {
                // Vehicle thumbnail placeholder
                RoundedRectangle(cornerRadius: 8)
                    .fill(theme.colors.surfaceVariant)
                    .frame(width: 72, height: 56)
                    .overlay(
                        Image(systemName: "car.side.fill")
                            .foregroundStyle(theme.colors.grey.darkest)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(vehicle.name)
                        .font(theme.typography.bodyLarge)
                        .fontWeight(.semibold)
                        .foregroundStyle(theme.colors.textPrimary)
                    Text("\(vehicle.year) · \(vehicle.color)")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.grey.darkest)
                    Text(vehicle.plate)
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(theme.colors.grey.darkest)
                }

                Spacer()

                ZStack {
                    Circle()
                        .stroke(isSelected ? theme.colors.textPrimary : theme.colors.border, lineWidth: 1.5)
                        .frame(width: 22, height: 22)
                    if isSelected {
                        Circle()
                            .fill(theme.colors.textPrimary)
                            .frame(width: 14, height: 14)
                    }
                }
            }
            .padding(16)
            .background(theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? theme.colors.textPrimary : Color.clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }
}
