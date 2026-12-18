// Dice Roller
// Dice game
import SwiftUI


struct ContentView: View {
    @State private var dice = [1, 1]
    @State private var rolls = 0
    @State private var history: [Int] = []
    var body: some View {
        VStack(spacing: 28) {
            HStack(spacing: 24) {
                ForEach(dice, id: \.self) { value in
                    Image(systemName: "die.face.\(value).fill")
                        .font(.system(size: 96)).foregroundStyle(.indigo)
                }
            }
            Text("Total: \(dice.reduce(0, +))").font(.title.bold())
            Button("Roll Dice") {
                withAnimation { dice = [Int.random(in: 1...6), Int.random(in: 1...6)] }
                rolls += 1; history.insert(dice.reduce(0, +), at: 0)
            }.buttonStyle(.borderedProminent)
            Text("Rolls: \(rolls)  Recent totals: \(history.prefix(8).map(String.init).joined(separator: ", "))")
                .font(.caption).foregroundStyle(.secondary)
        }.padding().navigationTitle("Dice Roller")
    }
}
#Preview { NavigationStack { ContentView() } }
