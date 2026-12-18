// Music Player UI
// Music player interface
import SwiftUI


struct Song: Identifiable { let id = UUID(); let title: String; let artist: String; let length: Double }
struct ContentView: View {
    private let songs = [
        Song(title: "Tune Jo Na Kaha", artist: "Pritam, Mohit Chauhan", length: 216),
        Song(title: "Sahiba", artist: "Aditya Rikhari", length: 193),
        Song(title: "Iris", artist: "The Goo Goo Dolls", length: 289),
        Song(title: "Night Changes", artist: "One Direction", length: 226)
    ]
    @State private var index = 0
    @State private var playing = false
    @State private var progress = 0.0
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var body: some View {
        VStack(spacing: 24) {
            RoundedRectangle(cornerRadius: 24).fill(Color.purple.gradient)
                .frame(width: 240, height: 240)
                .overlay(Image(systemName: "music.note").font(.system(size: 80)).foregroundStyle(.white))
            Text(songs[index].title).font(.title2.bold())
            Text(songs[index].artist).foregroundStyle(.secondary)
            ProgressView(value: progress, total: songs[index].length)
            HStack(spacing: 36) {
                Button { index = (index + songs.count - 1) % songs.count; progress = 0 } label: { Image(systemName: "backward.fill") }
                Button { playing.toggle() } label: { Image(systemName: playing ? "pause.circle.fill" : "play.circle.fill").font(.system(size: 56)) }
                Button { index = (index + 1) % songs.count; progress = 0 } label: { Image(systemName: "forward.fill") }
            }.font(.title)
            List(songs) { song in
                HStack { Text(song.title); Spacer(); Text(song.artist).font(.caption).foregroundStyle(.secondary) }
            }
        }.padding().navigationTitle("Music Player")
        .onReceive(ticker) { _ in if playing { progress = min(progress + 1, songs[index].length) } }
    }
}
#Preview { NavigationStack { ContentView() } }
