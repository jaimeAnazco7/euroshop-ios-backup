import SwiftUI

struct OnboardingView: View {
    private let onContinue: () -> Void

    init(onContinue: @escaping () -> Void) {
        self.onContinue = onContinue
    }

    var body: some View {
        ZStack {
            onboardingBackground

            VStack(spacing: 20) {
                Spacer(minLength: 0)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Services at\nyour reach")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.white)

                    Text("Find workshops, track your garage and manage appointments in one place.")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.85))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)

                Spacer()

                HStack(spacing: 8) {
                    Capsule()
                        .fill(.white)
                        .frame(width: 34, height: 8)
                    Capsule()
                        .fill(.white.opacity(0.35))
                        .frame(width: 10, height: 8)
                    Capsule()
                        .fill(.white.opacity(0.35))
                        .frame(width: 10, height: 8)
                }
                .padding(.bottom, 16)

                Button(action: onContinue) {
                    Text("Get started")
                        .font(.system(size: 16, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .tint(.white)
                .foregroundStyle(.black)
                .padding(.horizontal, 24)
                .padding(.bottom, 30)
            }
        }
    }

    private var onboardingBackground: some View {
        ZStack {
            Image("onboarding_car")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            LinearGradient(
                colors: [
                    .black.opacity(0.10),
                    .black.opacity(0.35),
                    .black.opacity(0.70),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        }
    }
}

#Preview {
    OnboardingView {}
}
