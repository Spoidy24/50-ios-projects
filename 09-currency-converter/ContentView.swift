// Currency Converter
// Currency conversion
import SwiftUI


struct ContentView: View {
    @State private var amount = "100"
    @State private var from = 0
    @State private var to = 1
    private let units = ["INR", "USD", "EUR", "GBP", "JPY"]
    private let rates = [1, 83, 90, 105, 0.55] // value of 1 unit in the base unit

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
        .navigationTitle("Currency Converter")
    }
}

#Preview { NavigationStack { ContentView() } }
