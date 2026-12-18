// Decision Maker
// Random decisions
import SwiftUI


struct ContentView: View {
    private let items = ["Yes, go for it", "Not today", "Ask a friend", "Flip again tomorrow", "Absolutely yes", "Hard no"]
    @State private var current = "Yes, go for it"
    @State private var shown = 1

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "wand.and.stars").font(.system(size: 52)).foregroundStyle(.purple)
            Text(current).font(.title3.bold())
                .multilineTextAlignment(.center)
                .frame(minHeight: 90)
            Button("Decide For Me") {
                withAnimation { current = items.randomElement() ?? current }
                shown += 1
            }
            .buttonStyle(.borderedProminent)
            Text("Shown \(shown) times").font(.caption).foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle("Decision Maker")
    }
}

#Preview { NavigationStack { ContentView() } }
