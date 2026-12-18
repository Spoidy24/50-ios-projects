// Split Bill
// Bill splitting
import SwiftUI


struct ContentView: View {
    @State private var a = 1200.0
    @State private var b = 4.0
    private var result: Double { a / max(b,1) }

    var body: some View {
        Form {
            Section("Total bill (Rs)") {
                Slider(value: $a, in: 100...10000, step: 1)
                Text("\(Int(a))").font(.headline)
            }
            Section("People") {
                Slider(value: $b, in: 1...20, step: 1)
                Text("\(Int(b))").font(.headline)
            }
            Section("Each person pays") {
                Text(String(format: "Rs %.0f", result))
                    .font(.largeTitle.bold()).foregroundStyle(.blue)
            }
        }
        .navigationTitle("Split Bill")
    }
}

#Preview { NavigationStack { ContentView() } }
