// Password Generator
// Password tool
import SwiftUI


struct ContentView: View {
    @State private var length = 14.0
    @State private var useSymbols = true
    @State private var useNumbers = true
    @State private var password = "Tap Generate"
    var body: some View {
        Form {
            Section("Generated Password") {
                Text(password).font(.title3.monospaced()).textSelection(.enabled)
            }
            Section("Options") {
                Slider(value: $length, in: 8...32, step: 1)
                Text("Length: \(Int(length))")
                Toggle("Numbers", isOn: $useNumbers)
                Toggle("Symbols", isOn: $useSymbols)
            }
            Button("Generate") { generate() }.buttonStyle(.borderedProminent)
        }.navigationTitle("Password Generator")
    }
    private func generate() {
        var pool = Array("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ")
        if useNumbers { pool += Array("0123456789") }
        if useSymbols { pool += Array("!@#$%^&*") }
        password = String((0..<Int(length)).map { _ in pool.randomElement()! })
    }
}
#Preview { NavigationStack { ContentView() } }
