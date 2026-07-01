import SwiftUI
import UIKit
import DesignSystem

/// My profile screen (Figma "Mi perfil"): avatar, name, notification preferences.
struct ProfileView: View {
    @State private var viewModel: ProfileViewModel
    @Environment(\.theme) private var theme
    @Environment(\.dismiss) private var dismiss

    init(viewModel: ProfileViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    private enum Asset {
        static let iconBack = "GarageIconBack"
        static let avatar = "ProfileAvatar"
        static let iconCamera = "ProfileIconCamera"
    }

    private enum Metrics {
        static let hPad: CGFloat = 16
        static let backSize: CGFloat = 44
        static let avatarSize: CGFloat = 112
        static let cameraButtonSize: CGFloat = 36
        static let cardRadius: CGFloat = 14
        static let rowIconBoxWidth: CGFloat = 34
        static let rowIconBoxHeight: CGFloat = 40
        static let toggleWidth: CGFloat = 52
        static let toggleHeight: CGFloat = 28
        static let toggleKnob: CGFloat = 24
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: theme.spacing.lg) {
                    profileHeader
                    preferencesCard
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.top, 56)
                .padding(.bottom, theme.spacing.xl)
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)

            backButton
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .task { await viewModel.load() }
        .overlay {
            if viewModel.isLoading, viewModel.profile == nil {
                ProgressView("Cargando perfil…")
            }
        }
    }

    private var backButton: some View {
        Button { dismiss() } label: {
            Image(Asset.iconBack)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 20, height: 20)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(width: Metrics.backSize, height: Metrics.backSize)
                .background(theme.colors.surface)
                .clipShape(Circle())
                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Volver")
        .padding(.leading, Metrics.hPad)
        .padding(.top, 8)
    }

    private var profileHeader: some View {
        VStack(spacing: 15) {
            ZStack(alignment: .bottomTrailing) {
                avatarImage
                    .frame(width: Metrics.avatarSize, height: Metrics.avatarSize)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(theme.colors.surface, lineWidth: 3)
                    )

                Button {
                    // Photo picker — out of scope until media API exists.
                } label: {
                    cameraButtonLabel
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Cambiar foto de perfil")
                .offset(x: 4, y: 4)
            }

            Text(viewModel.displayName)
                .font(theme.typography.title2)
                .fontWeight(.bold)
                .foregroundStyle(theme.colors.textPrimary)

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(theme.colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }

            if let profile = viewModel.profile {
                NavigationLink {
                    EditProfileView(
                        viewModel: DependencyContainer.shared.makeEditProfileViewModel(profile: profile),
                        onSaved: {
                            Task { await viewModel.load() }
                        }
                    )
                } label: {
                    Text("Editar perfil")
                        .font(theme.typography.bodyMedium)
                        .fontWeight(.semibold)
                        .foregroundStyle(theme.colors.dark.base)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(theme.colors.surface)
                        .clipShape(Capsule())
                        .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 2)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Editar perfil")
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(theme.colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }

            profilePagerDots
        }
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder
    private var avatarImage: some View {
        if UIImage(named: Asset.avatar) != nil {
            Image(Asset.avatar)
                .resizable()
                .scaledToFill()
        } else {
            Circle()
                .fill(theme.colors.surfaceVariant)
                .overlay {
                    Image(systemName: "person.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(theme.colors.textSecondary)
                }
        }
    }

    private var cameraButtonLabel: some View {
        Group {
            if UIImage(named: Asset.iconCamera) != nil {
                Image(Asset.iconCamera)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                    .foregroundStyle(theme.colors.textPrimary)
            } else {
                Image(systemName: "camera.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(theme.colors.textPrimary)
            }
        }
        .frame(width: Metrics.cameraButtonSize, height: Metrics.cameraButtonSize)
        .background(theme.colors.surface)
        .clipShape(Circle())
        .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 4)
    }

    /// Decorative pager from Figma (static until multi-profile exists).
    private var profilePagerDots: some View {
        HStack(spacing: 4) {
            Capsule()
                .fill(theme.colors.dark.darkest)
                .frame(width: 32, height: 6)
            Capsule()
                .fill(theme.colors.grey.light)
                .frame(width: 14, height: 6)
            Capsule()
                .fill(theme.colors.grey.light)
                .frame(width: 14, height: 6)
        }
    }

    private var preferencesCard: some View {
        VStack(alignment: .leading, spacing: 7) {
            Text("Preferencias de notificaciones")
                .font(theme.typography.bodyLarge)
                .fontWeight(.bold)
                .foregroundStyle(theme.colors.dark.darkest)

            Text("Personaliza qué tipo de notificaciones deseas recibir")
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: 0) {
                ForEach(Array(ProfileNotificationPreference.allCases.enumerated()), id: \.element.id) { index, preference in
                    if index > 0 {
                        Divider()
                            .overlay(theme.colors.divider)
                    }
                    notificationRow(preference)
                }
            }
            .padding(.top, theme.spacing.sm)
        }
        .padding(.horizontal, 23)
        .padding(.vertical, 24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
    }

    private func notificationRow(_ preference: ProfileNotificationPreference) -> some View {
        HStack(alignment: .center, spacing: 12) {
            rowIcon(for: preference)
            VStack(alignment: .leading, spacing: 0) {
                Text(preference.title)
                    .font(theme.typography.bodyLarge)
                    .foregroundStyle(theme.colors.dark.darkest)
                Text(preference.subtitle)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(theme.colors.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 8)
            profileToggle(isOn: binding(for: preference))
        }
        .padding(.vertical, 12)
    }

    private func rowIcon(for preference: ProfileNotificationPreference) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(theme.colors.surfaceVariant)
                .frame(width: Metrics.rowIconBoxWidth, height: Metrics.rowIconBoxHeight)

            if UIImage(named: preference.iconAssetName) != nil {
                Image(preference.iconAssetName)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(theme.colors.textPrimary)
            } else {
                Image(systemName: systemSymbol(for: preference))
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(theme.colors.textPrimary)
            }
        }
    }

    private func systemSymbol(for preference: ProfileNotificationPreference) -> String {
        switch preference {
        case .discounts: "ticket"
        case .promotions: "tag"
        case .benefits: "star"
        }
    }

    private func binding(for preference: ProfileNotificationPreference) -> Binding<Bool> {
        Binding(
            get: { viewModel.isEnabled(for: preference) },
            set: { viewModel.setEnabled($0, for: preference) }
        )
    }

    private func profileToggle(isOn: Binding<Bool>) -> some View {
        Button {
            isOn.wrappedValue.toggle()
        } label: {
            ZStack(alignment: isOn.wrappedValue ? .trailing : .leading) {
                Capsule()
                    .fill(isOn.wrappedValue ? theme.colors.dark.darkest : theme.colors.grey.base)
                    .frame(width: Metrics.toggleWidth, height: Metrics.toggleHeight)
                Circle()
                    .fill(theme.colors.surface)
                    .frame(width: Metrics.toggleKnob, height: Metrics.toggleKnob)
                    .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                    .padding(2)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isOn.wrappedValue ? "Activado" : "Desactivado")
    }
}
