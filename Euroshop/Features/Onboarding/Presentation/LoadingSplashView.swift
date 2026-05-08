import SwiftUI

struct LoadingSplashView: View {
    private let onFinished: () -> Void
    @State private var didScheduleTransition = false

    init(onFinished: @escaping () -> Void) {
        self.onFinished = onFinished
    }

    var body: some View {
        ZStack {
            Color(hex: "2A394F")
                .ignoresSafeArea()

            Image("euroshop_logo")
                .resizable()
                .scaledToFit()
                .frame(width: 197, height: 107)
        }
        .onAppear {
            guard !didScheduleTransition else { return }
            didScheduleTransition = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                onFinished()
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
    LoadingSplashView {}
}
