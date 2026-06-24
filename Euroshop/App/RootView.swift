import SwiftUI
import DesignSystem

struct RootView: View {
    @Environment(\.theme) private var theme
    @State private var viewModel = DependencyContainer.shared.makeRootViewModel()
    @State private var router = AppRouter()
    @State private var authRouter = AppRouter()

    var body: some View {
        Group {
            switch viewModel.flow {
            case .loading:
                NavigationStack {
                    ZStack {
                        theme.colors.background
                            .ignoresSafeArea()
                        LoadingSplashView {
                            viewModel.handleSplashFinished()
                        }
                    }
                }
            case .onboarding:
                NavigationStack {
                    ZStack {
                        theme.colors.background
                            .ignoresSafeArea()
                        OnboardingView {
                            viewModel.handleOnboardingFinished()
                        }
                    }
                }
            case .login:
                authNavigationStack
            case .home:
                mainNavigationStack
            }
        }
    }

    private var authNavigationStack: some View {
        NavigationStack(path: $authRouter.path) {
            LoginView(viewModel: DependencyContainer.shared.makeLoginViewModel()) {
                viewModel.userDidAuthenticate()
            }
            .navigationDestination(for: AppRoute.self) { route in
                authRouteDestination(for: route)
            }
        }
        .environment(authRouter)
    }

    private var mainNavigationStack: some View {
        NavigationStack(path: $router.path) {
            HomeView(viewModel: DependencyContainer.shared.makeHomeViewModel()) {
                viewModel.signOut()
            }
            .navigationDestination(for: AppRoute.self) { route in
                routeDestination(for: route)
            }
        }
        .environment(router)
        .applyTheme(.euroshop)
    }

    @ViewBuilder
    private func authRouteDestination(for route: AppRoute) -> some View {
        switch route {
        case .register:
            RegisterView(viewModel: DependencyContainer.shared.makeRegisterViewModel()) {
                viewModel.userDidAuthenticate()
            }
        case .forgotPassword:
            ForgotPasswordView(viewModel: DependencyContainer.shared.makeForgotPassowrdViewModel())
        case .forgotPasswordConfirmation(let email):
            ForgotPasswordConfirmationView(email: email)
        case .resetPassword(let token):
            ResetPasswordView(viewModel: DependencyContainer.shared.makeResetPassowrdViewModel(token: token))
        default:
            EmptyView()
        }
    }

    private func sideMenuPlaceholder(title: String) -> some View {
        Text(title)
            .font(theme.typography.title2)
            .foregroundStyle(theme.colors.textPrimary)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(theme.colors.background)
    }

    @ViewBuilder
    private func routeDestination(for route: AppRoute) -> some View {
        switch route {
        case .mapExplore:
            MapExploreView(viewModel: DependencyContainer.shared.makeMapExploreViewModel())
        case .home:
            sideMenuPlaceholder(title: "Inicio")
        case .garage:
            GarageGeneralInfoView(
                viewModel: DependencyContainer.shared.makeGarageGeneralInfoViewModel()
            )
        case .garageAddVehicle:
            GarageAddVehicleView(
                viewModel: DependencyContainer.shared.makeGarageAddVehicleViewModel()
            )
        case .garageAddVehicleSuccess(let vehicleId):
            GarageAddVehicleSuccessView(addedVehicleId: vehicleId)
        case .appointments:
            AppointmentHistoryListView(
                viewModel: DependencyContainer.shared.makeAppointmentHistoryListViewModel()
            )
        case .appointmentHistoryDetail(let detail):
            AppointmentHistoryDetailView(
                viewModel: DependencyContainer.shared.makeAppointmentHistoryDetailViewModel(detail: detail)
            )
        case .appointmentHistoryDetailExpanded(let detail):
            AppointmentHistoryDetailExpandedView(
                viewModel: DependencyContainer.shared.makeAppointmentHistoryDetailExpandedViewModel(detail: detail)
            )
        case .profile:
            ProfileView(viewModel: DependencyContainer.shared.makeProfileViewModel())
        case .promotions:
            PromotionsBenefitsView(
                viewModel: DependencyContainer.shared.makePromotionsBenefitsViewModel()
            )
        case .store:
            StoreView(viewModel: DependencyContainer.shared.makeStoreViewModel())
        case .storeAccessoryDetail(let accessoryId):
            StoreAccessoryDetailView(
                viewModel: DependencyContainer.shared.makeStoreAccessoryDetailViewModel(accessoryId: accessoryId)
            )
        case .storeCheckout(let accessoryId):
            StoreCheckoutView(
                viewModel: DependencyContainer.shared.makeStoreCheckoutViewModel(accessoryId: accessoryId)
            )
        case .storeCheckoutSelectCoupon(let accessoryId, let discountCode, let appliedDiscount):
            StoreCheckoutCouponPickerView(
                viewModel: DependencyContainer.shared.makeStoreCheckoutCouponPickerViewModel(
                    accessoryId: accessoryId,
                    discountCode: discountCode,
                    appliedDiscount: appliedDiscount
                )
            )
        case .storeCheckoutSuccess(let accessoryId, let appliedDiscount):
            StoreCheckoutSuccessView(
                viewModel: DependencyContainer.shared.makeStoreCheckoutSuccessViewModel(
                    accessoryId: accessoryId,
                    appliedDiscount: appliedDiscount
                )
            )
        case .storeCheckoutSuccessDetail(let accessoryId, let appliedDiscount):
            StoreCheckoutSuccessDetailView(
                viewModel: DependencyContainer.shared.makeStoreCheckoutSuccessDetailViewModel(
                    accessoryId: accessoryId,
                    appliedDiscount: appliedDiscount
                )
            )
        case .storeCheckoutFailure(let accessoryId):
            StoreCheckoutFailureView(accessoryId: accessoryId)
        case .discounts:
            MyCouponsView(
                viewModel: DependencyContainer.shared.makeMyCouponsViewModel()
            )
        case .help:
            HelpView(viewModel: DependencyContainer.shared.makeHelpViewModel())
        case .settings:
            sideMenuPlaceholder(title: "Configuración")
        case .workshopsNearby:
            WorkshopsNearbyView(viewModel: DependencyContainer.shared.makeWorkshopsNearbyViewModel())
        case .appointmentBookingAdvisor(let workshop):
            AppointmentAdvisorSelectionView(
                viewModel: DependencyContainer.shared.makeAppointmentAdvisorSelectionViewModel(
                    workshop: workshop
                )
            )
        case .appointmentBookingDate(let draft):
            AppointmentDateSelectionView(
                viewModel: DependencyContainer.shared.makeAppointmentDateSelectionViewModel(draft: draft)
            )
        case .appointmentBookingTime(let draft):
            AppointmentTimeSelectionView(
                viewModel: DependencyContainer.shared.makeAppointmentTimeSelectionViewModel(draft: draft)
            )
        case .appointmentBookingSummary(let draft):
            AppointmentBookingSummaryView(
                viewModel: DependencyContainer.shared.makeAppointmentBookingSummaryViewModel(draft: draft)
            )
        case .appointmentBookingSuccess:
            AppointmentBookingSuccessView(
                viewModel: DependencyContainer.shared.makeAppointmentBookingSuccessViewModel()
            )
        default:
            EmptyView()
        }
    }
}

#Preview {
    RootView()
        .applyTheme(.euroshop)
}
