import SwiftUI
import DesignSystem

struct OnboardingView: View {
    @Environment(\.theme) private var theme
    private let onContinue: () -> Void

    init(onContinue: @escaping () -> Void) {
        self.onContinue = onContinue
    }

    private enum Metrics {
        static let titleBlockSpacing: CGFloat = 8
        static let headlineWidth: CGFloat = 318
        static let headlineHeight: CGFloat = 96
        static let subheadlineHeight: CGFloat = 54
        static let copyLeadingInset: CGFloat = 27
        static let copyTopInset: CGFloat = 110
        static let bottomSectionSpacing: CGFloat = 20
        static let primaryButtonWidth: CGFloat = 131
        static let primaryButtonHeight: CGFloat = 56
        static let buttonRowHorizontalInset: CGFloat = 20
        static let chevronFontSize: CGFloat = 16
        static let chevronFrameWidth: CGFloat = 23
        static let chevronFrameHeight: CGFloat = 28
        static let chevronRowWidth: CGFloat = 92
        static let actionBarWidth: CGFloat = 359
        static let actionBarHeight: CGFloat = 70
        static let actionBarCornerRadius: CGFloat = 32
        static let actionBarLeadingOutset: CGFloat = 15
        static let bottomInset: CGFloat = 44
        static let titleLineSpacing: CGFloat = 0
        static let buttonLineSpacing: CGFloat = 9
        static let subheadlineTracking: CGFloat = -0.4
        static let buttonTracking: CGFloat = -0.18
        static let gradientTopOpacity: Double = 0.10
        static let gradientMidOpacity: Double = 0.35
        static let gradientBottomOpacity: Double = 0.70
    }

    var body: some View {
        ZStack {
            onboardingBackground

            VStack(alignment: .leading, spacing: Metrics.titleBlockSpacing) {
                Text("Servicios a tu alcance")
                    .font(theme.typography.title1)
                    .lineSpacing(Metrics.titleLineSpacing)
                    .foregroundStyle(.white)
                    .frame(width: Metrics.headlineWidth, height: Metrics.headlineHeight, alignment: .topLeading)

                Text("Encuentra talleres cercanos según lo que necesites.")
                    .font(theme.typography.bodyLarge)
                    .tracking(Metrics.subheadlineTracking)
                    .foregroundStyle(.white)
                    .frame(width: Metrics.headlineWidth, height: Metrics.subheadlineHeight, alignment: .topLeading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.leading, Metrics.copyLeadingInset)
            .padding(.top, Metrics.copyTopInset)

            VStack(spacing: Metrics.bottomSectionSpacing) {
                Spacer()
                HStack(spacing: 0) {
                    Button(action: onContinue) {
                        Text("Entendido")
                            .font(theme.typography.button)
                            .lineSpacing(Metrics.buttonLineSpacing)
                            .tracking(Metrics.buttonTracking)
                            .foregroundStyle(.white)
                            .frame(width: Metrics.primaryButtonWidth, height: Metrics.primaryButtonHeight)
                            .background(theme.colors.button.dark)
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                    .padding(.leading, Metrics.buttonRowHorizontalInset)

                    Spacer(minLength: 0)

                    HStack(spacing: 0) {
                        ForEach(Array([0.23, 0.45, 0.80, 1.0].enumerated()), id: \.offset) { _, opacity in
                            Image(systemName: "chevron.right")
                                .font(.system(size: Metrics.chevronFontSize, weight: .semibold))
                                .foregroundStyle(theme.colors.grey.light)
                                .opacity(opacity)
                                .frame(width: Metrics.chevronFrameWidth, height: Metrics.chevronFrameHeight)
                        }
                    }
                    .frame(width: Metrics.chevronRowWidth, height: Metrics.chevronFrameHeight, alignment: .leading)
                    .padding(.trailing, Metrics.buttonRowHorizontalInset)
                }
                .frame(width: Metrics.actionBarWidth, height: Metrics.actionBarHeight)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: Metrics.actionBarCornerRadius, style: .continuous))
                .padding(.leading, Metrics.actionBarLeadingOutset)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, Metrics.bottomInset)
            }
        }
    }

    private var onboardingBackground: some View {
        GeometryReader { geometry in
            ZStack {
                Image("onboarding_car")
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
                    .ignoresSafeArea()

                LinearGradient(
                    colors: [
                        .black.opacity(Metrics.gradientTopOpacity),
                        .black.opacity(Metrics.gradientMidOpacity),
                        .black.opacity(Metrics.gradientBottomOpacity),
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            }
        }
    }
}

#Preview {
    OnboardingView {}
        .applyTheme(.euroshop)
}
