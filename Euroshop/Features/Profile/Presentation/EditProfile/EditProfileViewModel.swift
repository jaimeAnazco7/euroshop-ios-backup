import Foundation
import Observation
import UIComponents

@Observable
@MainActor
final class EditProfileViewModel {
    var firstName: String
    var additionalName: String
    var paternalLastName: String
    var maternalLastName: String
    var email: String
    var phone: String
    var address: String
    var birthDate: Date

    var genderOptions: [DropdownOption] = []
    var selectedGender: DropdownOption?

    var departmentOptions: [DropdownOption] = []
    var selectedDepartment: DropdownOption?

    var provinceOptions: [DropdownOption] = []
    var selectedProvince: DropdownOption?

    var districtOptions: [DropdownOption] = []
    var selectedDistrict: DropdownOption?

    private(set) var isLoadingCatalogs = false
    private(set) var isSaving = false
    private(set) var errorMessage: String?
    private(set) var didSave = false

    private let updateProfile: UpdateProfileUseCase
    private let getLocationCatalog: GetLocationCatalogUseCase
    private let getMasterItems: GetMasterItemsUseCase
    private var catalogsLoaded = false

    init(
        profile: Profile,
        updateProfile: UpdateProfileUseCase,
        getLocationCatalog: GetLocationCatalogUseCase,
        getMasterItems: GetMasterItemsUseCase
    ) {
        self.updateProfile = updateProfile
        self.getLocationCatalog = getLocationCatalog
        self.getMasterItems = getMasterItems

        firstName = profile.firstName
        additionalName = profile.additionalName ?? ""
        paternalLastName = profile.paternalLastName ?? ""
        maternalLastName = profile.maternalLastName ?? ""
        email = profile.email ?? ""
        phone = profile.phone ?? ""
        address = profile.address ?? ""
        birthDate = profile.birthDate ?? Date()

        selectedGender = profile.gender?.toDropdownOption()
        selectedDepartment = profile.department?.toDropdownOption()
        selectedProvince = profile.province?.toDropdownOption()
        selectedDistrict = profile.district?.toDropdownOption()
    }

    var canSave: Bool {
        !firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isSaving
    }

    func loadCatalogs() async {
        isLoadingCatalogs = true
        errorMessage = nil
        defer { isLoadingCatalogs = false }

        do {
            async let genders = getMasterItems.execute(code: .gender)
            async let departments = getLocationCatalog.execute(level: .departments)

            let genderItems = try await genders
            let departmentItems = try await departments

            genderOptions = genderItems.map { $0.toDropdownOption() }
            departmentOptions = departmentItems.map { $0.toDropdownOption() }

            if let departmentId = selectedDepartment?.id {
                await reloadProvinces(departmentId: departmentId, preserveSelection: true)
            }

            catalogsLoaded = true
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudieron cargar los catálogos."
        }
    }

    func onDepartmentChanged() async {
        guard catalogsLoaded else { return }
        selectedProvince = nil
        selectedDistrict = nil
        provinceOptions = []
        districtOptions = []

        guard let departmentId = selectedDepartment?.id else { return }
        await reloadProvinces(departmentId: departmentId, preserveSelection: false)
    }

    func onProvinceChanged() async {
        guard catalogsLoaded else { return }
        selectedDistrict = nil
        districtOptions = []

        guard let provinceId = selectedProvince?.id else { return }
        await reloadDistricts(provinceId: provinceId, preserveSelection: false)
    }

    func save() async {
        guard canSave else { return }

        isSaving = true
        errorMessage = nil
        defer { isSaving = false }

        let update = ProfileUpdate(
            firstName: trimmedOrNil(firstName),
            additionalName: trimmedOrNil(additionalName),
            paternalLastName: trimmedOrNil(paternalLastName),
            maternalLastName: trimmedOrNil(maternalLastName),
            genderId: selectedGender?.id,
            birthDate: birthDate,
            email: trimmedOrNil(email),
            phone: trimmedOrNil(phone),
            address: trimmedOrNil(address),
            departmentId: selectedDepartment?.id,
            provinceId: selectedProvince?.id,
            districtId: selectedDistrict?.id
        )

        do {
            try await updateProfile.execute(update)
            didSave = true
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudo guardar el perfil."
        }
    }

    private func reloadProvinces(departmentId: String, preserveSelection: Bool) async {
        do {
            let items = try await getLocationCatalog.execute(level: .provinces(departmentId: departmentId))
            provinceOptions = items.map { $0.toDropdownOption() }

            if preserveSelection, let current = selectedProvince {
                selectedProvince = matchOption(in: provinceOptions, from: current)
            }

            if let provinceId = selectedProvince?.id {
                await reloadDistricts(provinceId: provinceId, preserveSelection: preserveSelection)
            }
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudieron cargar las provincias."
        }
    }

    private func reloadDistricts(provinceId: String, preserveSelection: Bool) async {
        do {
            let items = try await getLocationCatalog.execute(level: .districts(provinceId: provinceId))
            districtOptions = items.map { $0.toDropdownOption() }

            if preserveSelection, let current = selectedDistrict {
                selectedDistrict = matchOption(in: districtOptions, from: current)
            }
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudieron cargar los distritos."
        }
    }

    private func matchOption(in options: [DropdownOption], from current: DropdownOption) -> DropdownOption? {
        options.first(where: { $0.id == current.id })
    }

    private func trimmedOrNil(_ value: String) -> String? {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}

extension EditProfileViewModel {
    static func make(profile: Profile, repository: ProfileRepository, addressRepository: AddressRepository, mastersRepository: MastersRepository) -> EditProfileViewModel {
        EditProfileViewModel(
            profile: profile,
            updateProfile: UpdateProfileUseCase(repository: repository),
            getLocationCatalog: GetLocationCatalogUseCase(repository: addressRepository),
            getMasterItems: GetMasterItemsUseCase(repository: mastersRepository)
        )
    }

    static func preview() -> EditProfileViewModel {
        let profile = Profile(
            id: "preview-profile",
            firstName: "Juan",
            additionalName: nil,
            paternalLastName: "Rios",
            maternalLastName: nil,
            gender: nil,
            birthDate: nil,
            email: "ejemplo@gmail.com",
            phone: "999888777",
            address: "Av. Test 123",
            documentNumber: "87654321",
            department: nil,
            province: nil,
            district: nil,
            vehicles: [],
            appointments: []
        )
        return make(
            profile: profile,
            repository: ProfileRepositoryImpl.preview,
            addressRepository: AddressRepositoryImpl(
                remoteDataSource: AddressRemoteDataSource(api: DependencyContainer.shared.apiClient)
            ),
            mastersRepository: DependencyContainer.shared.mastersRepository
        )
    }
}
