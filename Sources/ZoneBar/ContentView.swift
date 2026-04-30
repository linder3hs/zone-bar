import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: SettingsStore
    @State private var showAdd = false
    @State private var showSettings = false

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("ZoneBar")
                    .font(.system(size: 13, weight: .semibold))
                Spacer()
                Button {
                    showAdd = true
                } label: {
                    Image(systemName: "plus.circle")
                        .font(.system(size: 14))
                }
                .buttonStyle(.plain)
                .foregroundStyle(Color.accentColor)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)

            Divider()

            // Clock list
            if store.clocks.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "clock.badge.plus")
                        .font(.system(size: 32))
                        .foregroundStyle(.secondary)
                    Text("No clocks yet")
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                    Button("Add a clock") { showAdd = true }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.small)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
            } else {
                List {
                    ForEach(store.clocks) { clock in
                        ClockRowView(clock: clock)
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .contextMenu {
                                Button(role: .destructive) {
                                    if let idx = store.clocks.firstIndex(where: { $0.id == clock.id }) {
                                        store.removeClock(at: IndexSet(integer: idx))
                                    }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                    .onDelete { store.removeClock(at: $0) }
                    .onMove { store.moveClock(from: $0, to: $1) }
                }
                .listStyle(.plain)
                .frame(maxHeight: 280)
            }

            Divider()

            // Time Travel
            TimeTravelBar()

            Divider()

            // Toolbar
            HStack(spacing: 0) {
                Button {
                    showAdd = true
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "plus")
                        Text("Add Clock")
                    }
                    .font(.system(size: 12))
                }
                .buttonStyle(.plain)
                .foregroundStyle(Color.accentColor)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .frame(maxWidth: .infinity, alignment: .leading)

                Divider()
                    .frame(height: 20)

                Button {
                    showSettings = true
                } label: {
                    Image(systemName: "gearshape")
                        .font(.system(size: 13))
                }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
            }
        }
        .frame(width: 300)
        .sheet(isPresented: $showAdd) {
            AddClockView().environmentObject(store)
        }
        .sheet(isPresented: $showSettings) {
            SettingsView().environmentObject(store)
        }
    }
}
