// Age Calculator
// Age from birth date
import SwiftUI


struct ContentView: View {
    @State private var birthDate = Calendar.current.date(byAdding: .year, value: -20, to: Date()) ?? Date()
    private var age: DateComponents {
        Calendar.current.dateComponents([.year, .month, .day], from: birthDate, to: Date())
    }
    var body: some View {
        Form {
            DatePicker("Date of Birth", selection: $birthDate, in: ...Date(), displayedComponents: .date)
            Section("Your Age") {
                Text("\(age.year ?? 0) years, \(age.month ?? 0) months, \(age.day ?? 0) days")
                    .font(.title3.bold())
            }
        }.navigationTitle("Age Calculator")
    }
}
#Preview { NavigationStack { ContentView() } }
