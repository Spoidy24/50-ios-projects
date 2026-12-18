// Tic Tac Toe
// Two player game
import SwiftUI


struct ContentView: View {
    @State private var board = Array(repeating: "", count: 9)
    @State private var xTurn = true
    private let lines = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]]
    private var winner: String? {
        for line in lines {
            let v = board[line[0]]
            if !v.isEmpty && line.allSatisfy({ board[$0] == v }) { return v }
        }
        return board.contains("") ? nil : "Draw"
    }
    var body: some View {
        VStack(spacing: 24) {
            Text(winner.map { $0 == "Draw" ? "It is a draw" : "\($0) wins!" } ?? "\(xTurn ? "X" : "O") to play")
                .font(.title2.bold())
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
                ForEach(0..<9, id: \.self) { i in
                    Button(board[i]) {
                        guard board[i].isEmpty && winner == nil else { return }
                        board[i] = xTurn ? "X" : "O"; xTurn.toggle()
                    }
                    .font(.largeTitle.bold())
                    .frame(height: 90).frame(maxWidth: .infinity)
                    .background(.blue.opacity(0.12)).cornerRadius(14)
                }
            }
            Button("New Game") { board = Array(repeating: "", count: 9); xTurn = true }
                .buttonStyle(.borderedProminent)
        }
        .padding().navigationTitle("Tic Tac Toe")
    }
}
#Preview { NavigationStack { ContentView() } }
