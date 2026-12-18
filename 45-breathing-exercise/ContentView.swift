// Breathing Exercise
// Breathing animation
import SwiftUI


struct ContentView: View {
    @State private var expanded = false
    @State private var cycles = 0
    var body: some View {
        VStack(spacing: 32) {
            Circle().fill(Color.teal.gradient)
                .frame(width: expanded ? 260 : 140, height: expanded ? 260 : 140)
                .overlay(Text(expanded ? "Breathe In" : "Breathe Out").foregroundStyle(.white).bold())
                .animation(.easeInOut(duration: 4), value: expanded)
            Text("Cycles completed: \(cycles)").foregroundStyle(.secondary)
            Button(expanded ? "Stop" : "Start Breathing") {
                expanded.toggle()
                if !expanded { cycles += 1 }
            }.buttonStyle(.borderedProminent)
        }.padding().navigationTitle("Breathing Exercise")
    }
}
#Preview { NavigationStack { ContentView() } }
