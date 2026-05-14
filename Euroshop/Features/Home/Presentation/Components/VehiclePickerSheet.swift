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

            searchBar
                .padding(.horizontal, 24)
                .padding(.bottom, 16)

            ScrollView {
                Group {
                    if viewModel.filteredVehiclesForPicker.isEmpty {
                        emptySearchState
                            .padding(.top, 32)
                    } else {
                        VStack(spacing: 12) {
                            ForEach(viewModel.filteredVehiclesForPicker) { vehicle in
                                VehicleRow(
                                    vehicle: vehicle,
                                    isSelected: viewModel.pendingSelection?.id == vehicle.id
                                ) {
                                    viewModel.pendingSelection = vehicle
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 16)
            }
            .scrollBounceBehavior(.basedOnSize)

            addVehicleButton
                .padding(.horizontal, 24)
                .padding(.top, 8)

            confirmButton
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
                .padding(.top, 8)
        }
        .background(theme.colors.background)
        .onAppear {
            viewModel.resetVehiclePickerSearch()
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

    private var searchBar: some View {
        HStack(spacing: 12) {
            Image("VehiclePickerSearchIcon")
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 20, height: 20)
                .foregroundStyle(theme.colors.grey.darkest)
                .accessibilityHidden(true)

            TextField("Buscar vehículo…", text: $viewModel.vehiclePickerSearchQuery)
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textPrimary)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(theme.colors.border, lineWidth: 1)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Buscar vehículo")
    }

    private var emptySearchState: some View {
        Text("No hay vehículos que coincidan")
            .font(theme.typography.bodyMedium)
            .foregroundStyle(theme.colors.grey.darkest)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
    }

    private var addVehicleButton: some View {
        Button {
            viewModel.tapAddVehiclePlaceholder()
        } label: {
            Text("Agregar vehículo")
                .font(theme.typography.button)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(theme.colors.border, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
        .accessibilityHint("Próximamente disponible")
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
                vehicleThumbnail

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

    @ViewBuilder
    private var vehicleThumbnail: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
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
        .frame(width: 72, height: 56)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
