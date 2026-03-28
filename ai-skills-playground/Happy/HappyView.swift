import SwiftUI

struct HappyView: View {
    @StateObject private var viewModel: HappyViewModel
    
    init(viewModel: HappyViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Mood: \(viewModel.mood)")
                    .font(.largeTitle)
                    .bold()

                Text(viewModel.message)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Button(action: { viewModel.toggleMood() }) {
                    Label("Toggle Mood", systemImage: viewModel.isHappy ? "smiley" : "face.smiling")
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Happy")
        }
    }
}

#Preview {
    HappyView(viewModel: HappyViewModel())
}
