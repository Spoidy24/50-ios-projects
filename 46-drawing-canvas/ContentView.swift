// Drawing Canvas
// Drawing app
import SwiftUI


struct Stroke: Identifiable { let id = UUID(); var points: [CGPoint] = [] }
struct ContentView: View {
    @State private var strokes: [Stroke] = []
    @State private var colour = Color.blue
    var body: some View {
        VStack {
            Canvas { context, _ in
                for stroke in strokes where stroke.points.count > 1 {
                    var path = Path(); path.move(to: stroke.points[0])
                    for point in stroke.points.dropFirst() { path.addLine(to: point) }
                    context.stroke(path, with: .color(colour), lineWidth: 4)
                }
            }
            .background(Color.gray.opacity(0.08)).cornerRadius(16)
            .gesture(DragGesture(minimumDistance: 0)
                .onChanged { value in
                    if strokes.isEmpty || strokes[strokes.count - 1].points.isEmpty {
                        strokes.append(Stroke(points: [value.location]))
                    } else { strokes[strokes.count - 1].points.append(value.location) }
                }
                .onEnded { _ in strokes.append(Stroke()) })
            HStack {
                ColorPicker("Brush", selection: $colour)
                Spacer()
                Button("Undo") { if strokes.count > 1 { strokes.removeLast(2) } }
                Button("Clear") { strokes = [] }
            }.padding(.top)
        }.padding().navigationTitle("Drawing Canvas")
    }
}
#Preview { NavigationStack { ContentView() } }
