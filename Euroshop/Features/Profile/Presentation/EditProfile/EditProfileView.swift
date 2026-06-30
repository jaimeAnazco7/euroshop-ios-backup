import SwiftUI
import DesignSystem
import UIComponents

/// Edit profile form — `PUT /me/usuario` with location catalogs.
struct EditProfileView: View {
    @State private var viewModel: EditProfileViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    private let onSaved: () -> Void

    init(viewModel: EditProfileViewModel, onSaved: @escaping () -> Void = {}) {
        _viewModel = State(initialValue: viewModel)
        self.onSaved = onSaved
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let fieldSpacing: CGFloat = 14
    }

    var body: some View {
        ZStack {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: Metrics.fieldSpacing) {
                    titleBlock

                    if viewModel.isLoadingCatalogs {
                        ProgressView("Cargando datos…")
                            .frame(maxWidth: .infinity)
                    }

                    nameFields
                    contactFields
                    locationFields
                    birthDateField

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(theme.typography.bodySmall)
                            .foregroundStyle(theme.colors.textSecondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    saveButton
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, 16)
                .padding(.bottom, 40)
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)
        }
        .navigationTitle("Editar perfil")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.loadCatalogs() }
        .onChange(of: viewModel.selectedDepartment?.id) { _, _ in
            Task { await viewModel.onDepartmentChanged() }
        }
        .onChange(of: viewModel.selectedProvince?.id) { _, _ in
            Task { await viewModel.onProvinceChanged() }
        }
        .onChange(of: viewModel.didSave) { _, saved in
            if saved {
                onSaved()
                dismiss()
            }
        }
    }

    private var titleBlock: some View {
        Text("Actualiza tu información personal")
            .font(theme.typography.bodyMedium)
            .foregroundStyle(theme.colors.textSecondary)
            .padding(.bottom, theme.spacing.sm)
    }

    private var nameFields: some View {
        VStack(spacing: Metrics.fieldSpacing) {
            AuthTextField(placeholder: "Nombres", text: $viewModel.firstName)
            AuthTextField(placeholder: "Segundo nombre", text: $viewModel.additionalName)
            AuthTextField(placeholder: "Apellido paterno", text: $viewModel.paternalLastName)
            AuthTextField(placeholder: "Apellido materno", text: $viewModel.maternalLastName)
            EuroshopDropdownField(
                label: "Género",
                options: $viewModel.genderOptions,
                selected: $viewModel.selectedGender
            )
        }
    }

    private var contactFields: some View {
        VStack(spacing: Metrics.fieldSpacing) {
            AuthTextField(
                placeholder: "Correo electrónico",
                text: $viewModel.email,
                keyboardType: .emailAddress
            )
            AuthTextField(
                placeholder: "Teléfono",
                text: $viewModel.phone,
                keyboardType: .phonePad
            )
            AuthTextField(placeholder: "Dirección", text: $viewModel.address)
        }
    }

    private var locationFields: some View {
        VStack(spacing: Metrics.fieldSpacing) {
            EuroshopDropdownField(
                label: "Departamento",
                options: $viewModel.departmentOptions,
                selected: $viewModel.selectedDepartment
            )
            EuroshopDropdownField(
                label: "Provincia",
                options: $viewModel.provinceOptions,
                selected: $viewModel.selectedProvince
            )
            EuroshopDropdownField(
                label: "Distrito",
                options: $viewModel.districtOptions,
                selected: $viewModel.selectedDistrict
            )
        }
    }

    private var birthDateField: some View {
        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            Text("Fecha de nacimiento")
                .font(theme.typography.input)
                .foregroundStyle(theme.colors.textSecondary)
            DatePicker(
                "",
                selection: $viewModel.birthDate,
                displayedComponents: .date
            )
            .datePickerStyle(.compact)
            .labelsHidden()
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .frame(height: 56)
            .background(theme.colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(theme.colors.border, lineWidth: 1)
            )
        }
    }

    private var saveButton: some View {
        Button {
            Task { await viewModel.save() }
        } label: {
            Group {
                if viewModel.isSaving {
                    ProgressView()
                        .tint(theme.colors.surface)
                } else {
                    Text("Guardar cambios")
                        .font(theme.typography.bodyLarge)
                        .fontWeight(.semibold)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .foregroundStyle(theme.colors.surface)
            .background(viewModel.canSave ? theme.colors.dark.base : theme.colors.grey.darkest)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.canSave)
        .padding(.top, theme.spacing.md)
    }
}
