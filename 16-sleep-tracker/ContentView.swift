// Sleep Tracker
// Sleep routine
import SwiftUI


struct Item: Identifiable {
    let id = UUID()
    var name: String
    var done = false
}

struct ContentView: View {
    @State private var items = ["Phone away by 11", "No caffeine after 6", "Read before bed", "Lights out 11:30"].map { Item(name: $0) }
    @State private var newItem = ""
    private var completed: Int { items.filter(\.done).count }

    var body: some View {
        NavigationStack {
            VStack {
                ProgressView(value: Double(completed), total: Double(max(items.count, 1)))
                    .padding(.horizontal)
                Text("\(completed) of \(items.count) completed")
                    .font(.caption).foregroundStyle(.secondary)
                List {
                    ForEach($items) { $item in
                        HStack {
                            Image(systemName: item.done ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(item.done ? .green : .secondary)
                                .onTapGesture { item.done.toggle() }
                            Text(item.name).strikethrough(item.done)
                        }
                    }
                    .onDelete { items.remove(atOffsets: $0) }
                }
                HStack {
                    TextField("New routine step", text: $newItem)
                        .textFieldStyle(.roundedBorder)
                    Button("Add") {
                        let name = newItem.trimmingCharacters(in: .whitespaces)
                        guard !name.isEmpty else { return }
                        items.append(Item(name: name)); newItem = ""
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .navigationTitle("Sleep Tracker")
            .toolbar { EditButton() }
        }
    }
}

#Preview { ContentView() }
