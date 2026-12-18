// Colour Picker
// RGB colour tool
import SwiftUI


struct ContentView: View {
    @State private var red = 0.35
    @State private var green = 0.55
    @State private var blue = 0.95
    private var hex: String {
        String(format: "#%02X%02X%02X", Int(red*255), Int(green*255), Int(blue*255))
    }
    var body: some View {
        VStack(spacing: 24) {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(red: red, green: green, blue: blue))
                .frame(height: 220)
                .overlay(Text(hex).font(.title.bold()).foregroundStyle(.white))
            slider("Red", value: $red, tint: .red)
            slider("Green", value: $green, tint: .green)
            slider("Blue", value: $blue, tint: .blue)
            Button("Random Colour") {
                red = .random(in: 0...1); green = .random(in: 0...1); blue = .random(in: 0...1)
            }.buttonStyle(.borderedProminent)
        }.padding().navigationTitle("Colour Picker")
    }
    private func slider(_ label: String, value: Binding<Double>, tint: Color) -> some View {
        HStack { Text(label).frame(width: 60, alignment: .leading); Slider(value: value).tint(tint) }
    }
}
#Preview { NavigationStack { ContentView() } }
