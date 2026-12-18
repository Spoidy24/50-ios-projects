// Book Tracker
// Book list
import SwiftUI


struct Row: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let rating: Int
}

struct ContentView: View {
    private let rows = [
        Row(name: "The Power Of Hope And Love", detail: "By Rahul Jha", rating: 5),
        Row(name: "Atomic Habits", detail: "James Clear", rating: 5),
        Row(name: "Ikigai", detail: "Hector Garcia", rating: 4),
        Row(name: "Deep Work", detail: "Cal Newport", rating: 4)
    ]
    @State private var query = ""
    @State private var favourites: Set<UUID> = []
    private var filtered: [Row] {
        query.isEmpty ? rows : rows.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        List(filtered) { row in
            HStack {
                Image(systemName: "book").foregroundStyle(.blue)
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
        .navigationTitle("Book Tracker")
    }
}

#Preview { NavigationStack { ContentView() } }
