// Cricket Quiz
// IPL quiz
import SwiftUI


struct Question {
    let text: String
    let options: [String]
    let answer: Int
}

struct ContentView: View {
    private let questions = [
        Question(text: "Which team does Rahul support?", options: ["MI", "CSK", "Rajasthan Royals"], answer: 2),
        Question(text: "How many players in a cricket team on field?", options: ["10", "11", "12"], answer: 1),
        Question(text: "Orange Cap is for?", options: ["Most wickets", "Most runs", "Best fielder"], answer: 1)
    ]
    @State private var index = 0
    @State private var score = 0
    @State private var picked: Int? = nil

    var body: some View {
        VStack(spacing: 20) {
            if index < questions.count {
                Text("Question \(index + 1) of \(questions.count)")
                    .font(.caption).foregroundStyle(.secondary)
                ProgressView(value: Double(index), total: Double(questions.count))
                Text(questions[index].text).font(.title3.bold())
                    .multilineTextAlignment(.center)
                ForEach(questions[index].options.indices, id: \.self) { i in
                    Button(questions[index].options[i]) {
                        guard picked == nil else { return }
                        picked = i
                        if i == questions[index].answer { score += 1 }
                    }
                    .buttonStyle(.bordered)
                    .tint(picked == nil ? .blue : (i == questions[index].answer ? .green : .red))
                }
                if picked != nil {
                    Button("Next") { index += 1; picked = nil }
                        .buttonStyle(.borderedProminent)
                }
            } else {
                Image(systemName: "trophy.fill").font(.system(size: 56)).foregroundStyle(.yellow)
                Text("You scored \(score)/\(questions.count)").font(.title.bold())
                Button("Play Again") { index = 0; score = 0; picked = nil }
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .navigationTitle("Cricket Quiz")
    }
}

#Preview { NavigationStack { ContentView() } }
