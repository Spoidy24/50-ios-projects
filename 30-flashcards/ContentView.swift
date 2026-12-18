// Flashcards
// DSA revision
import SwiftUI


struct ContentView: View {
    private let cards: [(String, String)] = [("Time complexity of binary search?", "O(log n)"), ("Stack follows which order?", "LIFO"), ("Queue follows which order?", "FIFO"), ("Worst-case quicksort?", "O(n^2)"), ("BFS uses which structure?", "Queue")]
    @State private var index = 0
    @State private var flipped = false
    @State private var known = 0

    var body: some View {
        VStack(spacing: 24) {
            Text("Card \(index + 1) of \(cards.count) - Known: \(known)")
                .font(.caption).foregroundStyle(.secondary)
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(flipped ? Color.green.gradient : Color.blue.gradient)
                Text(flipped ? cards[index].1 : cards[index].0)
                    .font(.title2.bold()).foregroundStyle(.white)
                    .multilineTextAlignment(.center).padding()
            }
            .frame(height: 240)
            .onTapGesture { withAnimation { flipped.toggle() } }
            Text("Tap the card to flip").font(.caption).foregroundStyle(.secondary)
            HStack(spacing: 16) {
                Button("Still Learning") { next() }
                Button("I Know This") { known += 1; next() }
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .navigationTitle("Flashcards")
    }

    private func next() {
        flipped = false
        index = (index + 1) % cards.count
    }
}

#Preview { NavigationStack { ContentView() } }
