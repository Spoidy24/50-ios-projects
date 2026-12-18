// Typing Test
// Typing speed
import SwiftUI


struct ContentView: View {
    private let target = "the quick brown fox jumps over the lazy dog"
    @State private var typed = ""
    @State private var start: Date? = nil
    @State private var result = ""
    var body: some View {
        VStack(spacing: 24) {
            Text(target).font(.title3).multilineTextAlignment(.center)
            TextField("Start typing here", text: $typed, axis: .vertical)
                .textFieldStyle(.roundedBorder).autocorrectionDisabled()
                .onChange(of: typed) { _, newValue in
                    if start == nil && !newValue.isEmpty { start = Date() }
                    if newValue == target, let start {
                        let minutes = Date().timeIntervalSince(start) / 60
                        result = String(format: "%.0f WPM", Double(target.split(separator: " ").count) / max(minutes, 0.01))
                    }
                }
            if !result.isEmpty { Text(result).font(.largeTitle.bold()).foregroundStyle(.green) }
            Button("Restart") { typed = ""; start = nil; result = "" }
        }.padding().navigationTitle("Typing Test")
    }
}
#Preview { NavigationStack { ContentView() } }
