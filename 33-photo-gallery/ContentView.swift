// Photo Gallery
// Photo grid
import SwiftUI


struct ContentView: View {
    private let gradients: [[Color]] = [[.blue,.purple],[.orange,.pink],[.green,.teal],[.red,.orange],[.indigo,.cyan],[.purple,.pink],[.yellow,.orange],[.mint,.blue],[.brown,.orange]]
    @State private var selected: Int? = nil
    var body: some View {
        ScrollView {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3), spacing: 8) {
                ForEach(gradients.indices, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: gradients[i], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 110)
                        .overlay(Image(systemName: "photo").foregroundStyle(.white))
                        .onTapGesture { selected = i }
                }
            }.padding()
            if let selected { Text("Selected photo \(selected + 1) of \(gradients.count)").font(.headline) }
        }.navigationTitle("Photo Gallery")
    }
}
#Preview { NavigationStack { ContentView() } }
