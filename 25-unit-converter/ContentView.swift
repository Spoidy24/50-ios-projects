// Unit Converter
// Length conversion
import SwiftUI


struct ContentView: View {
    @State private var amount = "100"
    @State private var from = 0
    @State private var to = 1
    private let units = ["Metres", "Kilometres", "Miles", "Feet", "Inches"]
    private let rates = [1, 1000, 1609.34, 0.3048, 0.0254] // value of 1 unit in the base unit

    private var converted: Double {
        (Double(amount) ?? 0) * rates[from] / rates[to]
    }

    var body: some View {
        Form {
            Section("Amount") {
                TextField("Enter amount", text: $amount)
                    .keyboardType(.decimalPad)
                Picker("From", selection: $from) {
                    ForEach(units.indices, id: \.self) { Text(units[$0]).tag($0) }
                }
                Picker("To", selection: $to) {
                    ForEach(units.indices, id: \.self) { Text(units[$0]).tag($0) }
                }
            }
            Section("Result") {
                Text(String(format: "%.2f %@", converted, units[to]))
                    .font(.title.bold()).foregroundStyle(.blue)
            }
            Button("Swap") { swap(&from, &to) }
        }
        .navigationTitle("Unit Converter")
    }
}

#Preview { NavigationStack { ContentView() } }
