// Metronome
// BPM metronome
import SwiftUI


struct ContentView: View {
    @State private var bpm = 90.0
    @State private var beat = 0
    @State private var playing = false
    var body: some View {
        VStack(spacing: 28) {
            HStack(spacing: 16) {
                ForEach(0..<4, id: \.self) { i in
                    Circle().fill(playing && beat == i ? Color.orange : Color.gray.opacity(0.3))
                        .frame(width: 36, height: 36)
                }
            }
            Text("\(Int(bpm)) BPM").font(.largeTitle.bold())
            Slider(value: $bpm, in: 40...200, step: 1)
            Button(playing ? "Stop" : "Start") { playing.toggle() }.buttonStyle(.borderedProminent)
        }.padding().navigationTitle("Metronome")
        .task(id: playing) {
            while playing {
                try? await Task.sleep(nanoseconds: UInt64(60 / bpm * 1_000_000_000))
                if playing { beat = (beat + 1) % 4 }
            }
        }
    }
}
#Preview { NavigationStack { ContentView() } }
