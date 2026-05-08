import SwiftUI

struct OnboardingView: View {
    private let onContinue: () -> Void

    init(onContinue: @escaping () -> Void) {
        self.onContinue = onContinue
    }

    var body: some View {
        ZStack {
            onboardingBackground

            VStack(alignment: .leading, spacing: 8) {
                Text("Servicios a tu alcance")
                    .font(.system(size: 48, weight: .bold))
                    .lineSpacing(0)
                    .foregroundStyle(.white)
                    .frame(width: 318, height: 96, alignment: .topLeading)

                Text("Encuentra talleres cercanos según lo que necesites.")
                    .font(.system(size: 20, weight: .regular))
                    .tracking(-0.4)
                    .foregroundStyle(.white)
                    .frame(width: 318, height: 54, alignment: .topLeading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.leading, 27)
            .padding(.top, 110)

            VStack(spacing: 20) {
                Spacer()
                HStack(spacing: 0) {
                    Button(action: onContinue) {
                        Text("Entendido")
                            .font(.system(size: 18, weight: .semibold))
                            .lineSpacing(9)
                            .tracking(-0.18)
                            .foregroundStyle(.white)
                            .frame(width: 131, height: 56)
                            .background(Color(hex: "191C21"))
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                    .padding(.leading, 20)

                    Spacer(minLength: 0)

                    HStack(spacing: 0) {
                        ForEach(Array([0.23, 0.45, 0.80, 1.0].enumerated()), id: \.offset) { _, opacity in
                            Image(systemName: "chevron.right")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(Color(hex: "D9D9D9"))
                                .opacity(opacity)
                                .frame(width: 23, height: 28)
                        }
                    }
                    .frame(width: 92, height: 28, alignment: .leading)
                    .padding(.trailing, 20)
                }
                .frame(width: 359, height: 70)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                .padding(.leading, 15)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 44)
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
}

private extension Color {
    init(hex: String) {
        let sanitizedHex = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        let value = UInt64(sanitizedHex, radix: 16) ?? 0
        let red = Double((value >> 16) & 0xFF) / 255.0
        let green = Double((value >> 8) & 0xFF) / 255.0
        let blue = Double(value & 0xFF) / 255.0
        self.init(.sRGB, red: red, green: green, blue: blue, opacity: 1)
    }
}

#Preview {
    OnboardingView {}
}
