import Foundation

/// Maps Swagger `ActualizarUsuarioAppRequestDto` for `PUT /me/usuario`.
struct UpdateProfileRequestDTO: Encodable, Sendable {
    let firstName: String?
    let additionalName: String?
    let paternalLastName: String?
    let maternalLastName: String?
    let genderId: String?
    let birthDate: String?
    let email: String?
    let phone: String?
    let address: String?
    let districtId: String?
    let provinceId: String?
    let departmentId: String?

    enum CodingKeys: String, CodingKey {
        case firstName = "nombre"
        case additionalName = "nombreAdicional"
        case paternalLastName = "apellidoPaterno"
        case maternalLastName = "apellidoMaterno"
        case genderId = "idGenero"
        case birthDate = "fechaNacimiento"
        case email
        case phone = "telefono"
        case address = "direccion"
        case districtId = "idDistrito"
        case provinceId = "idProvincia"
        case departmentId = "idDepartamento"
    }
}
