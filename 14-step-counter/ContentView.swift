// Step Counter
// Daily steps
import SwiftUI


struct ContentView: View {
    @State private var count = 0
    private let goal = 10000
    private var progress: Double { min(Double(count) / Double(goal), 1) }

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "figure.walk").font(.system(size: 56)).foregroundStyle(.blue)
            Text("\(count) steps").font(.largeTitle.bold())
            Text("Goal: \(goal) steps").foregroundStyle(.secondary)
            ZStack {
                Circle().stroke(.gray.opacity(0.2), lineWidth: 16)
                Circle().trim(from: 0, to: progress)
                    .stroke(.blue, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text("\(Int(progress * 100))%").font(.title2.bold())
            }
            .frame(width: 180, height: 180)
            .animation(.easeInOut, value: progress)
            HStack(spacing: 16) {
                Button("-500") { count = max(0, count - 500) }
                Button("+500") { count += 500 }
                    .buttonStyle(.borderedProminent)
                Button("Reset") { count = 0 }
            }
            if count >= goal { Text("Goal reached. Nice work!").foregroundStyle(.green).bold() }
        }
        .padding()
        .navigationTitle("Step Counter")
    }
}

#Preview { NavigationStack { ContentView() } }
