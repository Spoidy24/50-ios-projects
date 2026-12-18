// Profile & Settings
// Profile screen
import SwiftUI


struct ContentView: View {
    @State private var darkMode = false
    @State private var notifications = true
    @State private var accent = Color.orange
    var body: some View {
        Form {
            Section {
                HStack(spacing: 16) {
                    Circle().fill(accent.gradient).frame(width: 64, height: 64)
                        .overlay(Text("R").font(.title.bold()).foregroundStyle(.white))
                    VStack(alignment: .leading) {
                        Text("Rahul Jha").font(.headline)
                        Text("CSE Student - Sambalpur").font(.caption).foregroundStyle(.secondary)
                        Text("github.com/Spoidy24").font(.caption).foregroundStyle(.blue)
                    }
                }
            }
            Section("Settings") {
                Toggle("Dark Mode", isOn: $darkMode)
                Toggle("Notifications", isOn: $notifications)
                ColorPicker("Accent Colour", selection: $accent)
            }
            Section("Stats") {
                LabeledContent("DSA Problems", value: "50")
                LabeledContent("Mini Projects", value: "50")
                LabeledContent("iOS Projects", value: "50")
            }
        }
        .navigationTitle("Profile & Settings")
        .preferredColorScheme(darkMode ? .dark : .light)
    }
}
#Preview { NavigationStack { ContentView() } }
