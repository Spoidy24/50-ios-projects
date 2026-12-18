// Calculator
// Four function calculator
import SwiftUI


struct ContentView: View {
    @State private var display = "0"
    @State private var stored: Double? = nil
    @State private var op: String? = nil
    private let rows = [["7","8","9","/"],["4","5","6","x"],["1","2","3","-"],["0","C","=","+"]]
    var body: some View {
        VStack(spacing: 16) {
            Text(display).font(.system(size: 56, weight: .bold)).frame(maxWidth: .infinity, alignment: .trailing)
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { key in
                        Button(key) { tap(key) }
                            .font(.title2.bold()).frame(maxWidth: .infinity, minHeight: 64)
                            .background(key == "=" ? Color.orange : Color.gray.opacity(0.18))
                            .foregroundStyle(key == "=" ? .white : .primary).cornerRadius(16)
                    }
                }
            }
        }.padding().navigationTitle("Calculator")
    }
    private func tap(_ key: String) {
        switch key {
        case "C": display = "0"; stored = nil; op = nil
        case "+", "-", "x", "/":
            stored = Double(display); op = key; display = "0"
        case "=":
            guard let s = stored, let o = op, let v = Double(display) else { return }
            let r: Double
            switch o { case "+": r = s+v; case "-": r = s-v; case "x": r = s*v; default: r = v == 0 ? 0 : s/v }
            display = r.truncatingRemainder(dividingBy: 1) == 0 ? String(Int(r)) : String(format: "%.4g", r)
            stored = nil; op = nil
        default:
            display = display == "0" ? key : display + key
        }
    }
}
#Preview { NavigationStack { ContentView() } }
