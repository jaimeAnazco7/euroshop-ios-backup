import Observation
import SwiftUI
import Authentication
import UIComponents

@Observable
@MainActor
final class LoginViewModel {
    var documentNumber: String = ""
    var password: String = ""
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var isAuthenticated: Bool = false
    var showAllErrors: Bool = false
    private(set) var failedAttempts: Int = 0
  
    var documentTypes: [DropdownOption] = []
    var selectedDocumentType: DropdownOption?

    var isAccountLocked: Bool { failedAttempts >= 3 }
  
    var documentTypeErrorMessage: String? {
      selectedDocumentType != nil ? nil : "Seleccione un tipo de documento."
    }
    var documentNumberErrorMessage: String? {
      if documentNumber.isEmpty {
        "Ingrese su número de documento."
      } else {
        isDocumentNumberValid ? nil : "Número de documento con formato incorrecto"
      }
    }
  
    var passwordErrorMessage: String? {
      !password.isEmpty ? nil : "Ingrese su contraseña."
    }

    var isFormValid: Bool {
        selectedDocumentType != nil && !documentNumber.isEmpty && !password.isEmpty
    }
  
    var isDocumentNumberValid: Bool {
      guard let selectedDocumentType = selectedDocumentType else { return true }
      
      switch selectedDocumentType.label {
      case "DNI":
        return documentNumber.count == 8
      case "RUC":
        return documentNumber.count == 11
      case "CE":
        return documentNumber.count == 9
      default:
        return true
      }
    }

    private let loginUseCase: LoginUseCase
    private let getMasterItemsUseCase: GetMasterItemsUseCase

    init(loginUseCase: LoginUseCase, getMasterItemsUseCase: GetMasterItemsUseCase) {
        self.loginUseCase = loginUseCase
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

    func login() async {
        guard isFormValid && isDocumentNumberValid else {
          showAllErrors = true
          return
        }
        guard !isAccountLocked else {
            errorMessage = AuthError.accountLocked.errorDescription
            return
        }
        guard let selectedDocumentType = selectedDocumentType else {
          return
        }
        
        isLoading = true
        errorMessage = nil

        do {
            try await loginUseCase.execute(documentType: selectedDocumentType.id, documentNumber: documentNumber, password: password)
            failedAttempts = 0
            isAuthenticated = true
        } catch let error as AuthError {
            switch error {
            case .accountNotVerified:
              // redirige a vista de verificar telefono
              errorMessage = error.errorDescription
            default:
              failedAttempts += 1
              errorMessage = error.errorDescription
            }
        } catch {
            failedAttempts += 1
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }

        isLoading = false
    }
}

extension LoginViewModel {
    static func make(
      authRepository: AuthRepository,
      mastersRepository: MastersRepository,
      authSesionManager: AuthSessionManager
    ) -> LoginViewModel {
        let loginUseCase = LoginUseCase(repository: authRepository, authSessionManger: authSesionManager)
        let getMasterItemsUseCase = GetMasterItemsUseCase(repository: mastersRepository)
        return LoginViewModel(loginUseCase: loginUseCase, getMasterItemsUseCase: getMasterItemsUseCase)
    }
}
