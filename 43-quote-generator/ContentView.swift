// Quote Generator
// Motivational quotes
import SwiftUI


struct ContentView: View {
    private let items = ["Discipline beats motivation.", "Small progress is still progress.", "Code today, flex tomorrow.", "Consistency compounds.", "Done is better than perfect."]
    @State private var current = "Discipline beats motivation."
    @State private var shown = 1

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "quote.bubble").font(.system(size: 52)).foregroundStyle(.purple)
            Text(current).font(.title3.bold())
                .multilineTextAlignment(.center)
                .frame(minHeight: 90)
            Button("New Quote") {
                withAnimation { current = items.randomElement() ?? current }
                shown += 1
            }
            .buttonStyle(.borderedProminent)
            Text("Shown \(shown) times").font(.caption).foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle("Quote Generator")
    }
}

#Preview { NavigationStack { ContentView() } }
