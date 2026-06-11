import Observation
import UIComponents
import Foundation

@Observable
@MainActor
final class RegisterViewModel {
    var firstName: String = ""
    var lastName: String = ""
    var documentType: String = ""
    var documentNumber: String = ""
    var email: String = ""
    var phone: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var hasAcceptedTerms: Bool = false
    var termsAcceptedAt: Date? = nil
    var isLoading: Bool = false
    var isRegistered: Bool = false
    var errorMessage: String? = nil
  
    var documentTypes: [DropdownOption] = []
    var selectedDocumentType: DropdownOption?

    var firstNameError: String? {
        guard !firstName.isEmpty else { return nil }
        return firstName.count >= 2 ? nil : "Ingresa tus nombres"
    }
  
    var lastNameError: String? {
        guard !lastName.isEmpty else { return nil }
        return lastName.count >= 2 ? nil : "Ingresa tus apellidos"
    }

    var emailError: String? {
        guard !email.isEmpty else { return nil }
        return isValidEmail(email) ? nil : "Ingresa un correo válido"
    }
  
    var phoneError: String? {
        guard !phone.isEmpty else { return nil }
        return phone.count == 9 ? nil : "Ingresa un número de telefono válido"
    }

    var passwordError: String? {
        guard !password.isEmpty else { return nil }
        return password.count >= 8 ? nil : "Mínimo 8 caracteres"
    }

    var confirmPasswordError: String? {
        guard !confirmPassword.isEmpty else { return nil }
        return confirmPassword == password ? nil : "Las contraseñas no coinciden"
    }

    var isFormValid: Bool {
        !firstName.isEmpty &&
        !lastName.isEmpty &&
        !documentType.isEmpty &&
        !documentNumber.isEmpty &&
        !phone.isEmpty &&
        isValidEmail(email) &&
        password.count >= 8 &&
        password == confirmPassword &&
        hasAcceptedTerms
    }

    private let registerUseCase: RegisterUseCase
    private let getMasterItemsUseCase: GetMasterItemsUseCase

    init(registerUseCase: RegisterUseCase, getMasterItemsUseCase: GetMasterItemsUseCase) {
        self.registerUseCase = registerUseCase
        self.getMasterItemsUseCase = getMasterItemsUseCase
    }
  
    func getDocumentTypes() async {
        do {
            let items = try await getMasterItemsUseCase.execute(code: MastersCode.documentType)
            documentTypes = items.map { $0.toDropdownOption() }
        } catch let error as MastersError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }
    }

    func toggleTerms() {
        hasAcceptedTerms.toggle()
        termsAcceptedAt = hasAcceptedTerms ? Date() : nil
    }

    func register() async {
        guard isFormValid, let acceptedAt = termsAcceptedAt else { return }
        isLoading = true
        errorMessage = nil

        do {
            _ = try await registerUseCase.execute(
                firstName: firstName,
                lastName: lastName,
                documentType: documentType,
                documentNumber: documentNumber,
                email: email,
                phone: phone,
                password: password,
                confirmPassword: confirmPassword,
                termsAcceptedAt: acceptedAt
            )
            isRegistered = true
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }

        isLoading = false
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}

extension RegisterViewModel {
    static func make(authRepository: AuthRepository, mastersRepository: MastersRepository) -> RegisterViewModel {
        let registerUseCase = RegisterUseCase(repository: authRepository)
        let getMasterItemsUseCase = GetMasterItemsUseCase(repository: mastersRepository)
        return RegisterViewModel(registerUseCase: registerUseCase, getMasterItemsUseCase: getMasterItemsUseCase)
    }
}
