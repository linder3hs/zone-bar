import Foundation
import Combine

final class SettingsStore: ObservableObject {
    @Published var clocks: [ClockEntry] {
        didSet { saveClocks() }
    }
    @Published var timeTravelOffset: Double = 0
    @Published var textSize: Double {
        didSet { UserDefaults.standard.set(textSize, forKey: "textSize") }
    }

    init() {
        if let data = UserDefaults.standard.data(forKey: "clockEntries"),
           let decoded = try? JSONDecoder().decode([ClockEntry].self, from: data) {
            clocks = decoded
        } else {
            clocks = ClockEntry.defaults
        }
        textSize = UserDefaults.standard.double(forKey: "textSize").nonZero ?? 14
    }

    private func saveClocks() {
        if let data = try? JSONEncoder().encode(clocks) {
            UserDefaults.standard.set(data, forKey: "clockEntries")
        }
    }

    func addClock(_ clock: ClockEntry) {
        clocks.append(clock)
    }

    func removeClock(at offsets: IndexSet) {
        clocks.remove(atOffsets: offsets)
    }

    func moveClock(from source: IndexSet, to destination: Int) {
        clocks.move(fromOffsets: source, toOffset: destination)
    }

    var offsetLabel: String {
        guard timeTravelOffset != 0 else { return "Now" }
        let total = Int(abs(timeTravelOffset))
        let sign = timeTravelOffset > 0 ? "+" : "-"
        let h = total / 3600
        let m = (total % 3600) / 60
        if m == 0 { return "\(sign)\(h)h" }
        return "\(sign)\(h)h \(m)m"
    }
}

private extension Double {
    var nonZero: Double? { self == 0 ? nil : self }
}
