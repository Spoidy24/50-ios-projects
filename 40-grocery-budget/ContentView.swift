// Grocery Budget
// Grocery spend
import SwiftUI


struct Entry: Identifiable {
    let id = UUID()
    let name: String
    let amount: Double
}

struct ContentView: View {
    @State private var entries = [Entry(name: "Vegetables", amount: 340), Entry(name: "Dairy", amount: 210), Entry(name: "Snacks", amount: 150)]
    @State private var name = ""
    @State private var amount = ""
    private var total: Double { entries.reduce(0) { $0 + $1.amount } }

    var body: some View {
        VStack {
            Text(String(format: "Total: Rs %.0f", total))
                .font(.title.bold()).padding(.top)
            List {
                ForEach(entries) { entry in
                    HStack {
                        Text(entry.name)
                        Spacer()
                        Text(String(format: "Rs %.0f", entry.amount)).bold()
                    }
                }
                .onDelete { entries.remove(atOffsets: $0) }
            }
            HStack {
                TextField("Name", text: $name).textFieldStyle(.roundedBorder)
                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad).textFieldStyle(.roundedBorder)
                    .frame(width: 100)
                Button("Add") {
                    guard let value = Double(amount), !name.isEmpty else { return }
                    entries.append(Entry(name: name, amount: value))
                    name = ""; amount = ""
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("Grocery Budget")
    }
}

#Preview { NavigationStack { ContentView() } }
