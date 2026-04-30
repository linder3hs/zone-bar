import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: SettingsStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Settings")
                    .font(.headline)
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .padding(14)

            Divider()

            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Label("Text Size", systemImage: "textformat.size")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.secondary)

                    HStack(spacing: 8) {
                        Text("A")
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                        Slider(value: $store.textSize, in: 11...20, step: 1)
                        Text("A")
                            .font(.system(size: 17))
                            .foregroundStyle(.secondary)
                    }
                    Text("Preview: \(Int(store.textSize))pt")
                        .font(.system(size: store.textSize))
                        .foregroundStyle(.secondary)
                }

                Divider()

                VStack(alignment: .leading, spacing: 6) {
                    Label("Global Shortcut", systemImage: "keyboard")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.secondary)
                    HStack(spacing: 4) {
                        ForEach(["⌘", "⇧", "Z"], id: \.self) { key in
                            Text(key)
                                .font(.system(size: 12, weight: .medium, design: .monospaced))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 3)
                                .background(Color(nsColor: .controlBackgroundColor))
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.secondary.opacity(0.3)))
                        }
                        Text("Toggle popover from anywhere")
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(14)

            Spacer()
        }
        .frame(width: 280)
    }
}
