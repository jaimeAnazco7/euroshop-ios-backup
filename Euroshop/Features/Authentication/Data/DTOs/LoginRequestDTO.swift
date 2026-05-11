struct LoginRequestDTO: Encodable, Sendable {
    let email: String
    let password: String
}
