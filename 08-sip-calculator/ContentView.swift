// SIP Calculator
// SIP projection
import SwiftUI


struct ContentView: View {
    @State private var a = 5000.0
    @State private var b = 10.0
    private var result: Double { a * ((pow(1.01, b*12) - 1) / 0.01) * 1.01 }

    var body: some View {
        Form {
            Section("Monthly SIP (Rs)") {
                Slider(value: $a, in: 500...50000, step: 1)
                Text("\(Int(a))").font(.headline)
            }
            Section("Years") {
                Slider(value: $b, in: 1...30, step: 1)
                Text("\(Int(b))").font(.headline)
            }
            Section("Projected value (12% p.a.)") {
                Text(String(format: "Rs %.0f", result))
                    .font(.largeTitle.bold()).foregroundStyle(.blue)
            }
        }
        .navigationTitle("SIP Calculator")
    }
}

#Preview { NavigationStack { ContentView() } }
