import Foundation

/// Maps Swagger `ClienteDetalleResponse` from `GET /me/perfil`.
struct ProfileDetailResponseDTO: Decodable, Sendable {
    let id: String?
    let firstName: String?
    let additionalName: String?
    let paternalLastName: String?
    let maternalLastName: String?
    let gender: ProfileCatalogItemResponseDTO?
    let documentType: ProfileCatalogItemResponseDTO?
    let birthDate: String?
    let documentNumber: String?
    let phone: String?
    let isPhoneVerified: Bool?
    let email: String?
    let address: String?
    let isAddressVerified: Bool?
    let department: ProfileCatalogItemResponseDTO?
    let province: ProfileCatalogItemResponseDTO?
    let district: ProfileCatalogItemResponseDTO?
    let dealership: ProfileCatalogItemResponseDTO?
    let vehicles: [ProfileVehicleResponseDTO]?
    let appointments: [ProfileAppointmentResponseDTO]?

    enum CodingKeys: String, CodingKey {
        case id
        case firstName = "nombre"
        case additionalName = "nombreAdicional"
        case paternalLastName = "apellidoPaterno"
        case maternalLastName = "apellidoMaterno"
        case gender = "genero"
        case documentType = "tipoDocumento"
        case birthDate = "fechaNacimiento"
        case documentNumber = "numDocumento"
        case phone = "telefono"
        case isPhoneVerified = "telefonoVerificado"
        case email
        case address = "direccion"
        case isAddressVerified = "direccionVerificada"
        case department = "departamento"
        case province = "provincia"
        case district = "distrito"
        case dealership = "concesionario"
        case vehicles = "vehiculos"
        case appointments = "citas"
    }
}

/// Maps Swagger `VehiculoClienteDto`.
struct ProfileVehicleResponseDTO: Decodable, Sendable {
    let id: String?
    let licensePlate: String?
    let brand: String?
    let model: String?
    let isLastSelected: Bool?

    enum CodingKeys: String, CodingKey {
        case id
        case licensePlate = "matricula"
        case brand = "marca"
        case model = "modelo"
        case isLastSelected = "ultimoSeleccionado"
    }
}

/// Maps Swagger `CitaClienteDto`.
struct ProfileAppointmentResponseDTO: Decodable, Sendable {
    let id: String?
    let scheduledAt: String?
    let description: String?
    let status: String?

    enum CodingKeys: String, CodingKey {
        case id
        case scheduledAt = "fechaCita"
        case description = "descripcion"
        case status = "estado"
    }
}

/// Maps Swagger `CatalogoItemDto`.
struct ProfileCatalogItemResponseDTO: Decodable, Sendable {
    let id: String?
    let description: String?

    enum CodingKeys: String, CodingKey {
        case id
        case description = "descripcion"
    }
}
