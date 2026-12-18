// Recipe List
// Recipes
import SwiftUI


struct Row: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let rating: Int
}

struct ContentView: View {
    private let rows = [
        Row(name: "Masala Maggi", detail: "10 min - Easy", rating: 5),
        Row(name: "Paneer Butter Masala", detail: "35 min - Medium", rating: 5),
        Row(name: "Veg Biryani", detail: "45 min - Medium", rating: 4),
        Row(name: "Cold Coffee", detail: "5 min - Easy", rating: 4)
    ]
    @State private var query = ""
    @State private var favourites: Set<UUID> = []
    private var filtered: [Row] {
        query.isEmpty ? rows : rows.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }

    var body: some View {
        List(filtered) { row in
            HStack {
                Image(systemName: "fork.knife").foregroundStyle(.blue)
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
        .navigationTitle("Recipe List")
    }
}

#Preview { NavigationStack { ContentView() } }
