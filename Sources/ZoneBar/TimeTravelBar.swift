import SwiftUI

struct TimeTravelBar: View {
    @EnvironmentObject private var store: SettingsStore

    var body: some View {
        VStack(spacing: 4) {
            HStack {
                Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                    .foregroundStyle(.secondary)
                    .font(.caption)
                Text("Time Travel")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                if store.timeTravelOffset != 0 {
                    Button("Reset") {
                        withAnimation(.easeOut(duration: 0.2)) {
                            store.timeTravelOffset = 0
                        }
                    }
                    .font(.caption)
                    .buttonStyle(.plain)
                    .foregroundStyle(Color.accentColor)
                }
            }

            Slider(value: $store.timeTravelOffset, in: -43200...43200, step: 900)
                .tint(store.timeTravelOffset == 0 ? .secondary : .accentColor)

            HStack {
                Text("-12h")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                Spacer()
                Text(store.offsetLabel)
                    .font(.caption)
                    .foregroundStyle(store.timeTravelOffset == 0 ? .secondary : .primary)
                    .fontWeight(store.timeTravelOffset == 0 ? .regular : .semibold)
                    .animation(.easeOut, value: store.timeTravelOffset)
                Spacer()
                Text("+12h")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
    }
}
