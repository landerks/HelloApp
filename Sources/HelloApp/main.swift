/// HelloApp - A minimal macOS application using AppKit
/// Displays a window with a button that shows an alert when clicked.

import AppKit

/// Application delegate handling window creation and lifecycle events.
class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!

    /// Called when the application finishes launching.
    /// Creates the main window and adds a button to it.
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Create main window (300x200 pixels, centered on screen)
        window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 300, height: 200),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        window.title = "Hello App"
        window.center()

        // Create button and position it in the window
        let button = NSButton(frame: NSRect(x: 100, y: 80, width: 100, height: 40))
        button.title = "Click Me"
        button.bezelStyle = .rounded
        button.target = self
        button.action = #selector(buttonClicked)

        // Add button to window and display
        window.contentView?.addSubview(button)
        window.makeKeyAndOrderFront(nil)
    }

    /// Handler for button click. Displays a "Goodbye" alert.
    @objc func buttonClicked() {
        let alert = NSAlert()
        alert.messageText = "Goodbye"
        alert.alertStyle = .informational
        alert.addButton(withTitle: "OK")
        alert.runModal()
    }

    /// Quit the app when the window is closed.
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

// MARK: - Application Entry Point

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)  // Show in dock as regular app
app.activate(ignoringOtherApps: true)  // Bring to foreground
app.run()  // Start the event loop
