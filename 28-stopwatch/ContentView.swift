// Stopwatch
// Stopwatch with laps
import SwiftUI


struct ContentView: View {
    @State private var elapsed = 0.0
    @State private var running = false
    @State private var laps: [Double] = []
    private let ticker = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()
    private func format(_ value: Double) -> String {
        String(format: "%02d:%04.1f", Int(value) / 60, value.truncatingRemainder(dividingBy: 60))
    }
    var body: some View {
        VStack(spacing: 24) {
            Text(format(elapsed)).font(.system(size: 60, weight: .bold, design: .rounded)).monospacedDigit()
            HStack(spacing: 16) {
                Button(running ? "Pause" : "Start") { running.toggle() }.buttonStyle(.borderedProminent)
                Button("Lap") { laps.insert(elapsed, at: 0) }.disabled(!running)
                Button("Reset") { running = false; elapsed = 0; laps = [] }
            }
            List(Array(laps.enumerated()), id: \.offset) { index, lap in
                HStack { Text("Lap \(laps.count - index)"); Spacer(); Text(format(lap)).monospacedDigit() }
            }
        }.padding().navigationTitle("Stopwatch")
        .onReceive(ticker) { _ in if running { elapsed += 0.1 } }
    }
}
#Preview { NavigationStack { ContentView() } }
