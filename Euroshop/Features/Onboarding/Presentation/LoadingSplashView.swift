import SwiftUI
import DesignSystem

struct LoadingSplashView: View {
    private let onFinished: () -> Void
    @State private var didScheduleTransition = false

    init(onFinished: @escaping () -> Void) {
        self.onFinished = onFinished
    }

    private enum Metrics {
        static let logoWidth: CGFloat = 197
        static let logoHeight: CGFloat = 107
        static let transitionDelaySeconds: Double = 1.5
    }

    var body: some View {
        ZStack {
            Color(hex: "2A394F")
                .ignoresSafeArea()

            Image("euroshop_logo")
                .resizable()
                .scaledToFit()
                .frame(width: Metrics.logoWidth, height: Metrics.logoHeight)
        }
        .onAppear {
            guard !didScheduleTransition else { return }
            didScheduleTransition = true
            DispatchQueue.main.asyncAfter(deadline: .now() + Metrics.transitionDelaySeconds) {
                onFinished()
            }
        }
    }
}

#Preview {
    LoadingSplashView {}
        .applyTheme(.euroshop)
}
