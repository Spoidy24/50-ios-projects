// Chat UI
// Messaging interface
import SwiftUI


struct Message: Identifiable { let id = UUID(); let text: String; let mine: Bool }
struct ContentView: View {
    @State private var messages = [
        Message(text: "Hey! Did you finish the DSA repo?", mine: false),
        Message(text: "Yes, 50 problems pushed", mine: true),
        Message(text: "Showoff level: maximum", mine: false)
    ]
    @State private var draft = ""
    var body: some View {
        VStack {
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(messages) { message in
                        HStack {
                            if message.mine { Spacer() }
                            Text(message.text).padding(10)
                                .background(message.mine ? Color.blue : Color.gray.opacity(0.2))
                                .foregroundStyle(message.mine ? .white : .primary)
                                .cornerRadius(16)
                            if !message.mine { Spacer() }
                        }
                    }
                }.padding()
            }
            HStack {
                TextField("Message", text: $draft).textFieldStyle(.roundedBorder)
                Button("Send") {
                    guard !draft.isEmpty else { return }
                    messages.append(Message(text: draft, mine: true)); draft = ""
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                        messages.append(Message(text: "Nice, tell me more!", mine: false))
                    }
                }.buttonStyle(.borderedProminent)
            }.padding()
        }.navigationTitle("Chat UI")
    }
}
#Preview { NavigationStack { ContentView() } }
