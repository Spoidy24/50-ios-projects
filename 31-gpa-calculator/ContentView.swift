// GPA Calculator
// Grade point average
import SwiftUI


struct ContentView: View {
    @State private var a = 82.0
    @State private var b = 5.0
    private var result: Double { a / 10 }

    var body: some View {
        Form {
            Section("Average marks percentage") {
                Slider(value: $a, in: 0...100, step: 1)
                Text("\(Int(a))").font(.headline)
            }
            Section("Subjects") {
                Slider(value: $b, in: 1...10, step: 1)
                Text("\(Int(b))").font(.headline)
            }
            Section("Your GPA (10-point scale)") {
                Text(String(format: "%.2f", result))
                    .font(.largeTitle.bold()).foregroundStyle(.blue)
            }
        }
        .navigationTitle("GPA Calculator")
    }
}

#Preview { NavigationStack { ContentView() } }
