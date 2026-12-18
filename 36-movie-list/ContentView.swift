// Movie List
// Movie catalogue
import SwiftUI


struct Row: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let rating: Int
}

struct ContentView: View {
    private let rows = [
        Row(name: "Avengers: Doomsday", detail: "Marvel - 2026", rating: 5),
        Row(name: "Spider-Verse", detail: "Animation", rating: 5),
        Row(name: "Interstellar", detail: "Sci-Fi", rating: 5),
        Row(name: "3 Idiots", detail: "Comedy Drama", rating: 4),
        Row(name: "Dangal", detail: "Sports Drama", rating: 4)
    ]
    @State private var query = ""
    @State private var favourites: Set<UUID> = []
    private var filtered: [Row] {
        query.isEmpty ? rows : rows.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        List(filtered) { row in
            HStack {
                Image(systemName: "film").foregroundStyle(.blue)
                VStack(alignment: .leading) {
                    Text(row.name).font(.headline)
                    Text(row.detail).font(.caption).foregroundStyle(.secondary)
                    Text(String(repeating: "*", count: row.rating))
                        .font(.caption).foregroundStyle(.orange)
                }
                Spacer()
                Image(systemName: favourites.contains(row.id) ? "heart.fill" : "heart")
                    .foregroundStyle(.red)
                    .onTapGesture {
                        if favourites.contains(row.id) { favourites.remove(row.id) }
                        else { favourites.insert(row.id) }
                    }
            }
        }
        .searchable(text: $query, prompt: "Search")
        .navigationTitle("Movie List")
    }
}

#Preview { NavigationStack { ContentView() } }
