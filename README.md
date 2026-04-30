# ZoneBar

A native macOS menu bar app for tracking multiple world clocks at a glance.

![macOS](https://img.shields.io/badge/macOS-13%2B-blue) ![Swift](https://img.shields.io/badge/Swift-5.9-orange) ![License](https://img.shields.io/badge/license-MIT-green)

## Features

- **Menu Bar Display** — Lives in your menu bar, out of the way until you need it
- **Time Travel** — Slide ±12 hours to preview what time it will be across all zones
- **Custom Labels** — Name each clock ("Mom", "Tokyo Office") and add emoji flags
- **Global Shortcut** — Toggle the popover with `⌘⇧Z` from any app
- **Adjustable Text Size** — Make it comfortable to read
- **Persistent** — Your clocks and settings survive restarts

## Use Cases

- Coordinating with remote teams across time zones
- Scheduling international meetings without the mental math
- Keeping track of home time while traveling
- Staying connected with family and friends abroad

## Requirements

- macOS 13 Ventura or later
- Swift 5.9+ (Xcode 15+ or Swift toolchain)

## Build & Run

```bash
git clone https://github.com/linder3hs/zone-bar.git
cd zone-bar

# Run in development
make dev

# Build a release bundle and launch
make run
```

## Project Structure

```
Sources/ZoneBar/
├── main.swift              # Entry point
├── AppDelegate.swift       # NSStatusItem + NSPopover setup
├── ClockEntry.swift        # Clock data model
├── SettingsStore.swift     # State management + UserDefaults persistence
├── HotKeyManager.swift     # Global keyboard shortcut (⌘⇧Z)
├── ContentView.swift       # Root popover view
├── ClockRowView.swift      # Single clock row (live ticking)
├── TimeTravelBar.swift     # ±12h time travel slider
├── TimezonePicker.swift    # Searchable timezone list
├── AddClockView.swift      # Add clock sheet
├── SettingsView.swift      # Preferences panel
└── Extensions.swift        # TimeZone helpers
```

## License

MIT — see [LICENSE](LICENSE)
