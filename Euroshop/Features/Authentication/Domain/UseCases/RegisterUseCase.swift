import Foundation
import SharedDomain

struct RegisterUseCase: Sendable {
    private let repository: any AuthRepository

    init(repository: any AuthRepository) {
        self.repository = repository
    }

    func execute(
      firstName: String,
      lastName: String,
      documentType: String,
      documentNumber: String,
      email: String,
      phone: String,
      password: String,
      confirmPassword: String,
      termsAcceptedAt: Date
    ) async throws -> UserSession {
        guard !firstName.isEmpty && !lastName.isEmpty && !documentType.isEmpty && !documentNumber.isEmpty else { throw AuthError.emptyFields }
        guard isValidEmail(email) else { throw AuthError.invalidEmail }
        guard password.count >= 8 else { throw AuthError.emptyFields }
        guard password == confirmPassword else { throw AuthError.emptyFields }
        let credentials = RegisterCredentials(
            firstName: firstName,
            lastName: lastName,
            documentType: documentType,
            documentNumber: documentNumber,
            email: email,
            phone: phone,
            password: password,
            termsAcceptedAt: termsAcceptedAt
        )
        return try await repository.register(with: credentials)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}
