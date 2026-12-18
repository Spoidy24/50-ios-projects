// Piano Keys
// Piano interface
import SwiftUI


struct ContentView: View {
    private let notes = ["C","D","E","F","G","A","B"]
    @State private var played: [String] = []
    var body: some View {
        VStack(spacing: 24) {
            Text(played.suffix(12).joined(separator: " ")).font(.title3.bold())
                .frame(minHeight: 30)
            HStack(spacing: 6) {
                ForEach(notes, id: \.self) { note in
                    Button(note) { played.append(note) }
                        .font(.title2.bold()).frame(maxWidth: .infinity, minHeight: 260)
                        .background(.white).foregroundStyle(.black)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(.gray))
                        .cornerRadius(10)
                }
            }
            Button("Clear Melody") { played = [] }
        }.padding().navigationTitle("Piano Keys")
    }
}
#Preview { NavigationStack { ContentView() } }
