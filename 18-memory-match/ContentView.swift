// Memory Match
// Card matching game
import SwiftUI


struct Card: Identifiable { let id = UUID(); let symbol: String; var faceUp = false; var matched = false }
struct ContentView: View {
    @State private var cards: [Card] = []
    @State private var firstPick: Int? = nil
    @State private var moves = 0
    private let symbols = ["star.fill","heart.fill","bolt.fill","leaf.fill","moon.fill","flame.fill"]
    var body: some View {
        VStack(spacing: 20) {
            Text("Moves: \(moves)").font(.headline)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
                ForEach(cards.indices, id: \.self) { i in
                    ZStack {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(cards[i].matched ? Color.green : (cards[i].faceUp ? Color.orange : Color.blue))
                        if cards[i].faceUp || cards[i].matched {
                            Image(systemName: cards[i].symbol).foregroundStyle(.white).font(.title)
                        }
                    }
                    .frame(height: 90)
                    .onTapGesture { tap(i) }
                }
            }
            Button("Shuffle & Restart") { start() }.buttonStyle(.borderedProminent)
        }
        .padding().navigationTitle("Memory Match").onAppear { if cards.isEmpty { start() } }
    }
    private func start() {
        cards = (symbols + symbols).shuffled().map { Card(symbol: $0) }
        firstPick = nil; moves = 0
    }
    private func tap(_ i: Int) {
        guard !cards[i].faceUp && !cards[i].matched else { return }
        cards[i].faceUp = true
        if let first = firstPick {
            moves += 1
            if cards[first].symbol == cards[i].symbol {
                cards[first].matched = true; cards[i].matched = true
            } else {
                let a = first, b = i
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    cards[a].faceUp = false; cards[b].faceUp = false
                }
            }
            firstPick = nil
        } else { firstPick = i }
    }
}
#Preview { NavigationStack { ContentView() } }
