// Weather UI
// Weather interface
import SwiftUI


struct City: Identifiable { let id = UUID(); let name: String; let temp: Int; let condition: String; let icon: String }
struct ContentView: View {
    private let cities = [
        City(name: "Sambalpur", temp: 26, condition: "Partly Cloudy", icon: "cloud.sun.fill"),
        City(name: "Patna", temp: 21, condition: "Foggy", icon: "cloud.fog.fill"),
        City(name: "Delhi", temp: 18, condition: "Sunny", icon: "sun.max.fill"),
        City(name: "Mumbai", temp: 30, condition: "Humid", icon: "humidity.fill"),
        City(name: "Bengaluru", temp: 24, condition: "Light Rain", icon: "cloud.rain.fill")
    ]
    @State private var selected = 0
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: cities[selected].icon).font(.system(size: 72)).foregroundStyle(.orange)
            Text("\(cities[selected].temp)°C").font(.system(size: 64, weight: .bold))
            Text(cities[selected].condition).foregroundStyle(.secondary)
            Picker("City", selection: $selected) {
                ForEach(cities.indices, id: \.self) { Text(cities[$0].name).tag($0) }
            }.pickerStyle(.segmented)
            Text("Sample data for UI practice - connect a weather API to go live.")
                .font(.caption).foregroundStyle(.secondary)
        }.padding().navigationTitle("Weather UI")
    }
}
#Preview { NavigationStack { ContentView() } }
