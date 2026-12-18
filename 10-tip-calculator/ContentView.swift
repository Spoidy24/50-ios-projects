// Tip Calculator
// Tip and total
import SwiftUI


struct ContentView: View {
    @State private var a = 800.0
    @State private var b = 10.0
    private var result: Double { a * (1 + b/100) }

    var body: some View {
        Form {
            Section("Bill amount (Rs)") {
                Slider(value: $a, in: 100...5000, step: 1)
                Text("\(Int(a))").font(.headline)
            }
            Section("Tip percentage") {
                Slider(value: $b, in: 0...30, step: 1)
                Text("\(Int(b))").font(.headline)
            }
            Section("Total to pay") {
                Text(String(format: "Rs %.0f", result))
                    .font(.largeTitle.bold()).foregroundStyle(.blue)
            }
        }
        .navigationTitle("Tip Calculator")
    }
}

#Preview { NavigationStack { ContentView() } }
