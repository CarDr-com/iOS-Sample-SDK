import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = SDKViewModel()

    var body: some View {

        ZStack {
            // ✅ Force white background
            Color.white
                .ignoresSafeArea()

            VStack(spacing: 20) {

                Text("OBDIQ Ultra SDK")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.black)

                Button {
                    viewModel.startSDK()
                } label: {
                    Text("Start SDK")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(radius: 3) // ✅ makes button pop
                }
                .padding(.horizontal, 24)
            }
        }
    }
}
