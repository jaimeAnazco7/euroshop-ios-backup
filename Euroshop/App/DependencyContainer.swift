import Foundation
import Maps
import AppConfiguration
import DeviceInfo
import Preferences
import UIComponents
import Networking
import Logging
import Storage
import Authentication

@MainActor
final class DependencyContainer: Sendable {
    static let shared = DependencyContainer()
    
    let apiClient: APIClient
  
    let sessionManager: SessionManager
    let preferencesManager: PreferencesManager
    let authSessionManager: AuthSessionManager
    
    let deviceInfoProvider: DeviceInfoProvider
    let appConfigurationProvider: AppConfigurationProvider
  
    let authRepository: AuthRepository
    let mastersRepository: MastersRepository
    let vehicleRepository: VehicleRepository
    let accessoryRepository: AccessoryRepository
    let couponRepository: CouponRepository
    let promotionRepository: PromotionRepository
    let profileRepository: ProfileRepository
    let addressRepository: AddressRepository
  
    lazy var mapSdk = MapsSdkInitializer(config: appConfigurationProvider)

    private init() {
        let userDefaultStorage = UserDefaultsStorage()
        
        // Device Info provider
        deviceInfoProvider = DefaultDeviceInfoProvider()
        // App Configuration provider
        appConfigurationProvider = DefaultAppConfigurationProvider()
      
        // Auth Session Manager
        let authLogger = OSLogger(subsystem: "Euroshop", category: "Authentication")
        authSessionManager = AuthSessionManager(storage: userDefaultStorage, logger: authLogger)
      
        // Preferences App Manager
        let preferencesLogger = OSLogger(subsystem: "Euroshop", category: "Preferences")
        preferencesManager = PreferencesManager(storage: userDefaultStorage, logger: preferencesLogger)
      
        sessionManager = SessionManager(authSessionManager: authSessionManager)
      
        // API Client
        let interceptor = AuthInterceptor(tokenProvider: authSessionManager)
      
        apiClient = DefaultAPIClient(baseUrl: appConfigurationProvider.baseUrlApi, interceptor: interceptor)
      
        // Datasources and repository
        let authDataSource = AuthRemoteDataSource(api: apiClient, deviceInfoProvider: deviceInfoProvider)
        authRepository = AuthRepositoryImpl(remoteDataSource: authDataSource)
      
        let mastersDataSource = MastersRemoteDataSource(api: apiClient)
        mastersRepository = MastersRepositoryImpl(remoteDataSource: mastersDataSource)
      
        vehicleRepository = VehicleRepositoryImpl()

        let accessoriesRemoteDataSource = AccessoriesRemoteDataSource(api: apiClient)
        accessoryRepository = AccessoryRepositoryImpl(
            remoteDataSource: accessoriesRemoteDataSource
        )

        let couponsRemoteDataSource = CouponsRemoteDataSource(api: apiClient)
        couponRepository = CouponRepositoryImpl(remoteDataSource: couponsRemoteDataSource)

        let promotionsRemoteDataSource = PromotionsRemoteDataSource(api: apiClient)
        promotionRepository = PromotionRepositoryImpl(remoteDataSource: promotionsRemoteDataSource)

        let profileRemoteDataSource = ProfileRemoteDataSource(api: apiClient)
        profileRepository = ProfileRepositoryImpl(remoteDataSource: profileRemoteDataSource)

        let addressRemoteDataSource = AddressRemoteDataSource(api: apiClient)
        addressRepository = AddressRepositoryImpl(remoteDataSource: addressRemoteDataSource)
    }

    func makeRootViewModel() -> RootViewModel {
        RootViewModel(sessionManager: sessionManager)
    }
  
    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel.make(authRepository: authRepository, mastersRepository: mastersRepository, authSesionManager: authSessionManager)
    }
  
    func makeRegisterViewModel() -> RegisterViewModel {
        RegisterViewModel.make(authRepository: authRepository, mastersRepository: mastersRepository)
    }
    
    func makeForgotPassowrdViewModel() -> ForgotPasswordViewModel {
        ForgotPasswordViewModel.make(authRepository: authRepository)
    }
  
    func makeResetPassowrdViewModel(token: String) -> ResetPasswordViewModel {
        ResetPasswordViewModel.make(token: token, authRepository: authRepository)
    }
  
    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel.make(vehicleRepository: vehicleRepository, authRepository: authRepository, authSesionManager: authSessionManager)
    }

    func makeMapExploreViewModel() -> MapExploreViewModel {
        MapExploreViewModel()
    }

    func makeWorkshopsNearbyViewModel() -> WorkshopsNearbyViewModel {
        WorkshopsNearbyViewModel.make()
    }

    func makeGarageGeneralInfoViewModel() -> GarageGeneralInfoViewModel {
        GarageGeneralInfoViewModel.make()
    }

    func makeGarageAddVehicleViewModel() -> GarageAddVehicleViewModel {
        GarageAddVehicleViewModel.make()
    }

    func makeAppointmentAdvisorSelectionViewModel(
        workshop: AppointmentWorkshopSnapshot
    ) -> AppointmentAdvisorSelectionViewModel {
        AppointmentAdvisorSelectionViewModel.make(workshop: workshop)
    }

    func makeAppointmentDateSelectionViewModel(
        draft: AppointmentBookingDraft
    ) -> AppointmentDateSelectionViewModel {
        AppointmentDateSelectionViewModel.make(draft: draft)
    }

    func makeAppointmentTimeSelectionViewModel(
        draft: AppointmentBookingDraft
    ) -> AppointmentTimeSelectionViewModel {
        AppointmentTimeSelectionViewModel.make(draft: draft)
    }

    func makeAppointmentBookingSummaryViewModel(
        draft: AppointmentBookingDraft
    ) -> AppointmentBookingSummaryViewModel {
        AppointmentBookingSummaryViewModel.make(draft: draft)
    }

    func makeAppointmentBookingSuccessViewModel() -> AppointmentBookingSuccessViewModel {
        AppointmentBookingSuccessViewModel.make()
    }

    func makeProfileViewModel() -> ProfileViewModel {
        ProfileViewModel.make(repository: profileRepository)
    }

    func makeEditProfileViewModel(profile: Profile) -> EditProfileViewModel {
        EditProfileViewModel.make(
            profile: profile,
            repository: profileRepository,
            addressRepository: addressRepository,
            mastersRepository: mastersRepository
        )
    }

    func makeAppointmentHistoryListViewModel() -> AppointmentHistoryListViewModel {
        AppointmentHistoryListViewModel.make()
    }

    func makeAppointmentHistoryDetailViewModel(
        detail: AppointmentHistoryDetail
    ) -> AppointmentHistoryDetailViewModel {
        AppointmentHistoryDetailViewModel.make(detail: detail)
    }

    func makeAppointmentHistoryDetailExpandedViewModel(
        detail: AppointmentHistoryDetail
    ) -> AppointmentHistoryDetailExpandedViewModel {
        AppointmentHistoryDetailExpandedViewModel.make(detail: detail)
    }

    func makeMyCouponsViewModel() -> MyCouponsViewModel {
        MyCouponsViewModel.make(repository: couponRepository)
    }

    func makePromotionsBenefitsViewModel() -> PromotionsBenefitsViewModel {
        PromotionsBenefitsViewModel.make(
            promotionRepository: promotionRepository,
            vehicleRepository: PromotionVehicleRepositoryImpl()
        )
    }

    func makeStoreViewModel() -> StoreViewModel {
        StoreViewModel.make(repository: accessoryRepository)
    }

    func makeStoreAccessoryDetailViewModel(accessoryId: String) -> StoreAccessoryDetailViewModel {
        StoreAccessoryDetailViewModel.make(accessoryId: accessoryId, repository: accessoryRepository)
    }

    func makeStoreCheckoutSummaryViewModel(accessoryId: String) -> StoreCheckoutSummaryViewModel {
        StoreCheckoutSummaryViewModel.make(
            accessoryId: accessoryId,
            accessoryRepository: accessoryRepository,
            couponRepository: couponRepository
        )
    }

    func makeStoreCheckoutViewModel(
        accessoryId: String,
        discountCode: String,
        appliedDiscount: Double
    ) -> StoreCheckoutViewModel {
        StoreCheckoutViewModel.make(
            accessoryId: accessoryId,
            discountCode: discountCode,
            appliedDiscount: appliedDiscount
        )
    }

    func makeStoreCheckoutResultViewModel(
        accessoryId: String,
        appliedDiscount: Double,
        outcome: StorePaymentResult
    ) -> StoreCheckoutResultViewModel {
        StoreCheckoutResultViewModel.make(
            accessoryId: accessoryId,
            appliedDiscount: appliedDiscount,
            outcome: outcome,
            repository: accessoryRepository
        )
    }

    func makeHelpViewModel() -> HelpViewModel {
        HelpViewModel.make()
    }
}
