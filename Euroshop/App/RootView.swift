import SwiftUI

struct RootView: View {
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                VStack(spacing: 16) {
                    Image(systemName: "car.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.blue)

                    Text("EUROSHOP")
                        .font(.system(size: 40, weight: .bold, design: .default))
                        .tracking(2)

                    Text("Automotive Solutions Platform")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(.gray)
                }

                Spacer()
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    RootView()
}
