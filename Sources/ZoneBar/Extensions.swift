import Foundation

extension TimeZone {
    var cityName: String {
        guard let last = identifier.split(separator: "/").last else { return identifier }
        return last.replacingOccurrences(of: "_", with: " ")
    }

    func formattedTime(for date: Date, showSeconds: Bool = false) -> String {
        let f = DateFormatter()
        f.timeZone = self
        f.dateFormat = showSeconds ? "HH:mm:ss" : "HH:mm"
        return f.string(from: date)
    }

    var utcOffset: String {
        let seconds = secondsFromGMT()
        let h = abs(seconds) / 3600
        let m = (abs(seconds) % 3600) / 60
        let sign = seconds >= 0 ? "+" : "-"
        if m == 0 { return "UTC\(sign)\(h)" }
        return String(format: "UTC%@%d:%02d", sign, h, m)
    }
}
