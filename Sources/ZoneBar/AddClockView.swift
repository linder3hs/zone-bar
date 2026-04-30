import SwiftUI

struct AddClockView: View {
    @EnvironmentObject private var store: SettingsStore
    @Environment(\.dismiss) private var dismiss

    @State private var label = ""
    @State private var emoji = ""
    @State private var timezoneID = "UTC"
    @State private var showPicker = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Add Clock")
                    .font(.headline)
                Spacer()
                Button { dismiss() } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .padding(14)

            Divider()

            VStack(spacing: 12) {
                HStack(spacing: 8) {
                    TextField("🌍", text: $emoji)
                        .font(.system(size: 22))
                        .frame(width: 40)
                        .multilineTextAlignment(.center)
                        .textFieldStyle(.roundedBorder)

                    TextField("Label (e.g. Tokyo Office)", text: $label)
                        .textFieldStyle(.roundedBorder)
                }

                Button {
                    showPicker = true
                } label: {
                    HStack {
                        Image(systemName: "globe")
                        Text(TimeZone(identifier: timezoneID)?.cityName ?? timezoneID)
                            .lineLimit(1)
                        Spacer()
                        Text(timezoneID)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(Color(nsColor: .controlBackgroundColor))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.2)))
                }
                .buttonStyle(.plain)

                Button("Add Clock") {
                    let entry = ClockEntry(
                        label: label.isEmpty ? (TimeZone(identifier: timezoneID)?.cityName ?? timezoneID) : label,
                        emoji: emoji,
                        timezoneID: timezoneID
                    )
                    store.addClock(entry)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
                .disabled(timezoneID.isEmpty)
            }
            .padding(14)
        }
        .frame(width: 280)
        .sheet(isPresented: $showPicker) {
            TimezonePicker { id in
                timezoneID = id
                if label.isEmpty {
                    label = TimeZone(identifier: id)?.cityName ?? ""
                }
            }
        }
    }
}
