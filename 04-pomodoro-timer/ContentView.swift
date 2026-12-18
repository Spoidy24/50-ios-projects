// Pomodoro
// Focus timer
import SwiftUI


struct ContentView: View {
    @State private var secondsLeft = 25 * 60
    @State private var running = false
    private let total = 25 * 60
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private var label: String {
        String(format: "%02d:%02d", secondsLeft / 60, secondsLeft % 60)
    }

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "timer").font(.system(size: 52)).foregroundStyle(.orange)
            Text(label).font(.system(size: 64, weight: .bold, design: .rounded))
                .monospacedDigit()
            ProgressView(value: Double(total - secondsLeft), total: Double(total))
            HStack(spacing: 16) {
                Button(running ? "Pause" : "Start") { running.toggle() }
                    .buttonStyle(.borderedProminent)
                Button("Reset") { running = false; secondsLeft = total }
            }
            if secondsLeft == 0 { Text("Time is up!").font(.title3.bold()).foregroundStyle(.green) }
        }
        .padding()
        .navigationTitle("Pomodoro")
        .onReceive(ticker) { _ in
            if running && secondsLeft > 0 { secondsLeft -= 1 }
            if secondsLeft == 0 { running = false }
        }
    }
}

#Preview { NavigationStack { ContentView() } }
