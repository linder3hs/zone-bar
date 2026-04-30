import AppKit

final class HotKeyManager {
    private var monitor: Any?

    // Default: Cmd+Shift+Z (keyCode 6)
    private let targetKeyCode: UInt16 = 6
    private let targetModifiers: NSEvent.ModifierFlags = [.command, .shift]

    func register(action: @escaping () -> Void) {
        monitor = NSEvent.addGlobalMonitorForEvents(matching: .keyDown) { [weak self] event in
            guard let self else { return }
            if event.keyCode == self.targetKeyCode,
               event.modifierFlags.intersection([.command, .shift, .option, .control]) == self.targetModifiers {
                DispatchQueue.main.async { action() }
            }
        }
    }

    func unregister() {
        if let monitor {
            NSEvent.removeMonitor(monitor)
        }
        monitor = nil
    }

    deinit { unregister() }
}
