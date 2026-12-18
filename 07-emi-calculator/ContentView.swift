// EMI Calculator
// Loan EMI
import SwiftUI


struct ContentView: View {
    @State private var a = 300000.0
    @State private var b = 36.0
    private var result: Double { (a * 1.10) / max(b,1) }

    var body: some View {
        Form {
            Section("Loan amount (Rs)") {
                Slider(value: $a, in: 10000...1000000, step: 1)
                Text("\(Int(a))").font(.headline)
            }
            Section("Tenure (months)") {
                Slider(value: $b, in: 6...84, step: 1)
                Text("\(Int(b))").font(.headline)
            }
            Section("Monthly EMI (approx, 10% p.a.)") {
                Text(String(format: "Rs %.0f", result))
                    .font(.largeTitle.bold()).foregroundStyle(.blue)
            }
        }
        .navigationTitle("EMI Calculator")
    }
}

#Preview { NavigationStack { ContentView() } }
