import Foundation

enum ProfileMapper {
    static func toDomain(_ dto: ProfileDetailResponseDTO) -> Profile? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let firstName = dto.firstName?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let vehicles = (dto.vehicles ?? []).compactMap(mapVehicle)
        let appointments = (dto.appointments ?? []).compactMap(mapAppointment)

        return Profile(
            id: id,
            firstName: firstName,
            additionalName: trimmedOrNil(dto.additionalName),
            paternalLastName: trimmedOrNil(dto.paternalLastName),
            maternalLastName: trimmedOrNil(dto.maternalLastName),
            gender: mapCatalogItem(dto.gender),
            birthDate: parseDate(dto.birthDate),
            email: trimmedOrNil(dto.email),
            phone: trimmedOrNil(dto.phone),
            address: trimmedOrNil(dto.address),
            documentNumber: trimmedOrNil(dto.documentNumber),
            department: mapCatalogItem(dto.department),
            province: mapCatalogItem(dto.province),
            district: mapCatalogItem(dto.district),
            vehicles: vehicles,
            appointments: appointments
        )
    }

    static func toUpdateDTO(_ update: ProfileUpdate) -> UpdateProfileRequestDTO {
        UpdateProfileRequestDTO(
            firstName: trimmedOrNil(update.firstName),
            additionalName: trimmedOrNil(update.additionalName),
            paternalLastName: trimmedOrNil(update.paternalLastName),
            maternalLastName: trimmedOrNil(update.maternalLastName),
            genderId: trimmedOrNil(update.genderId),
            birthDate: formatDate(update.birthDate),
            email: trimmedOrNil(update.email),
            phone: trimmedOrNil(update.phone),
            address: trimmedOrNil(update.address),
            districtId: trimmedOrNil(update.districtId),
            provinceId: trimmedOrNil(update.provinceId),
            departmentId: trimmedOrNil(update.departmentId)
        )
    }

    private static func mapCatalogItem(_ dto: ProfileCatalogItemResponseDTO?) -> ProfileCatalogItem? {
        guard let dto else { return nil }
        return LocationMapper.toDomain(dto)
    }

    private static func mapVehicle(_ dto: ProfileVehicleResponseDTO) -> ProfileVehicle? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        return ProfileVehicle(
            id: id,
            licensePlate: trimmedOrNil(dto.licensePlate),
            brand: trimmedOrNil(dto.brand),
            model: trimmedOrNil(dto.model),
            isLastSelected: dto.isLastSelected ?? false
        )
    }

    private static func mapAppointment(_ dto: ProfileAppointmentResponseDTO) -> ProfileAppointment? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        return ProfileAppointment(
            id: id,
            scheduledAt: parseDate(dto.scheduledAt),
            description: trimmedOrNil(dto.description),
            status: trimmedOrNil(dto.status)
        )
    }

    private static func trimmedOrNil(_ value: String?) -> String? {
        guard let value else { return nil }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    private static func formatDate(_ date: Date?) -> String? {
        guard let date else { return nil }
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter.string(from: date)
    }

    private static func parseDate(_ value: String?) -> Date? {
        guard let value, !value.isEmpty else { return nil }

        let fractional = ISO8601DateFormatter()
        fractional.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        let standard = ISO8601DateFormatter()
        standard.formatOptions = [.withInternetDateTime]

        for formatter in [fractional, standard] {
            if let date = formatter.date(from: value) {
                return date
            }
        }

        let fallback = DateFormatter()
        fallback.locale = Locale(identifier: "en_US_POSIX")
        fallback.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        return fallback.date(from: value)
    }
}
