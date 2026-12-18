// BMI Calculator
// Body Mass Index
import SwiftUI


struct ContentView: View {
    @State private var a = 68.0
    @State private var b = 172.0
    private var result: Double { a / pow(b/100, 2) }

    var body: some View {
        Form {
            Section("Weight (kg)") {
                Slider(value: $a, in: 30...150, step: 1)
                Text("\(Int(a))").font(.headline)
            }
            Section("Height (cm)") {
                Slider(value: $b, in: 120...210, step: 1)
                Text("\(Int(b))").font(.headline)
            }
            Section("Your BMI") {
                Text(String(format: "%.1f", result))
                    .font(.largeTitle.bold()).foregroundStyle(.blue)
            }
        }
        .navigationTitle("BMI Calculator")
    }
}

#Preview { NavigationStack { ContentView() } }
