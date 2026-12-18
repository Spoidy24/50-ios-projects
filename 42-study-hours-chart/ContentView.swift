// Study Hours
// Study chart
import SwiftUI


struct ContentView: View {
    private let data: [(String, Double)] = [("Mon", 2), ("Tue", 3), ("Wed", 2), ("Thu", 4), ("Fri", 3), ("Sat", 5), ("Sun", 4)]
    @State private var selected: String? = nil
    private var maxValue: Double { data.map { $0.1 }.max() ?? 1 }

    var body: some View {
        VStack(spacing: 20) {
            HStack(alignment: .bottom, spacing: 12) {
                ForEach(Array(data.enumerated()), id: \.offset) { _, item in
                    VStack {
                        Text("\(Int(item.1))").font(.caption.bold())
                        RoundedRectangle(cornerRadius: 6)
                            .fill(selected == item.0 ? Color.orange : Color.blue)
                            .frame(width: 34, height: 180 * item.1 / maxValue)
                        Text(item.0).font(.caption2)
                    }
                    .onTapGesture { selected = item.0 }
                }
            }
            .frame(height: 240)
            if let selected, let item = data.first(where: { $0.0 == selected }) {
                Text("\(item.0): \(Int(item.1)) hours").font(.headline)
            } else {
                Text("Tap a bar for details").foregroundStyle(.secondary)
            }
        }
        .padding()
        .navigationTitle("Study Hours")
    }
}

#Preview { NavigationStack { ContentView() } }
