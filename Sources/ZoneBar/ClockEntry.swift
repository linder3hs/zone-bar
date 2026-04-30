import Foundation

struct ClockEntry: Identifiable, Codable, Equatable {
    var id: UUID = .init()
    var label: String
    var emoji: String
    var timezoneID: String
}

extension ClockEntry {
    static let defaults: [ClockEntry] = [
        ClockEntry(label: "España", emoji: "🇪🇸", timezoneID: "Europe/Madrid"),
        ClockEntry(label: "Guatemala", emoji: "🇬🇹", timezoneID: "America/Guatemala"),
        ClockEntry(label: "San Francisco", emoji: "🌉", timezoneID: "America/Los_Angeles"),
        ClockEntry(label: "Honduras", emoji: "🇭🇳", timezoneID: "America/Tegucigalpa"),
    ]
}
