struct ResetPasswordRequestDTO: Sendable {
    let token: String
    let newPassword: String
}
