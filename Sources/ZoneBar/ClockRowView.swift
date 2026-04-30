import SwiftUI

struct ClockRowView: View {
    let clock: ClockEntry
    @EnvironmentObject private var store: SettingsStore

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { _ in
            row
        }
    }

    private var row: some View {
        let tz = TimeZone(identifier: clock.timezoneID) ?? .current
        let date = Date().addingTimeInterval(store.timeTravelOffset)
        let timeStr = tz.formattedTime(for: date)
        let city = tz.cityName

        return HStack(spacing: 10) {
            if !clock.emoji.isEmpty {
                Text(clock.emoji)
                    .font(.system(size: store.textSize + 2))
            }
            VStack(alignment: .leading, spacing: 1) {
                Text(clock.label)
                    .font(.system(size: store.textSize, weight: .medium))
                    .lineLimit(1)
                if clock.label.lowercased() != city.lowercased() {
                    Text(city)
                        .font(.system(size: store.textSize - 2))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 1) {
                Text(timeStr)
                    .font(.system(size: store.textSize, weight: .semibold, design: .monospaced))
                Text(tz.utcOffset)
                    .font(.system(size: store.textSize - 3))
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 7)
        .contentShape(Rectangle())
    }
}
