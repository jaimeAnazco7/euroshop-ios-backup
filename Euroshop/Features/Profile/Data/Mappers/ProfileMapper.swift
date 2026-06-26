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
            email: trimmedOrNil(dto.email),
            phone: trimmedOrNil(dto.phone),
            address: trimmedOrNil(dto.address),
            documentNumber: trimmedOrNil(dto.documentNumber),
            vehicles: vehicles,
            appointments: appointments
        )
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
