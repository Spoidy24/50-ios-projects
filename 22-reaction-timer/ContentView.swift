// Reaction Timer
// Reaction game
import SwiftUI


struct ContentView: View {
    @State private var state = "Tap Start, wait for green, then tap fast!"
    @State private var ready = false
    @State private var startTime = Date()
    @State private var best: Int? = nil
    var body: some View {
        VStack(spacing: 28) {
            RoundedRectangle(cornerRadius: 24)
                .fill(ready ? Color.green : Color.gray.opacity(0.3))
                .frame(height: 280)
                .overlay(Text(state).font(.title3.bold()).multilineTextAlignment(.center).padding())
                .onTapGesture {
                    guard ready else { return }
                    let ms = Int(Date().timeIntervalSince(startTime) * 1000)
                    state = "\(ms) ms"; ready = false
                    best = min(best ?? ms, ms)
                }
            if let best { Text("Best: \(best) ms").font(.headline) }
            Button("Start") {
                state = "Wait for green..."
                DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 1...3)) {
                    ready = true; startTime = Date(); state = "TAP!"
                }
            }.buttonStyle(.borderedProminent)
        }.padding().navigationTitle("Reaction Timer")
    }
}
#Preview { NavigationStack { ContentView() } }
