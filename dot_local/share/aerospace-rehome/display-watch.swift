// Runs aerospace-rehome shortly after the screen unlocks, the Mac wakes, or the
// display setup changes, so pinned windows return to their workspaces.
// Built and loaded by .chezmoiscripts/run_onchange_after_aerospace-display-watch.sh.
import AppKit

let rehome = NSHomeDirectory() + "/.local/bin/aerospace-rehome"
var pending: [DispatchWorkItem] = []

func run() {
    let p = Process()
    p.executableURL = URL(fileURLWithPath: rehome)
    do { try p.run(); p.waitUntilExit() } catch { print("rehome failed: \(error)") }
}

// Debounced; run twice because AeroSpace may still be re-laying out at the first pass.
func schedule() {
    pending.forEach { $0.cancel() }
    pending = [3.0, 10.0].map { delay in
        let item = DispatchWorkItem(block: run)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: item)
        return item
    }
}

DistributedNotificationCenter.default().addObserver(
    forName: .init("com.apple.screenIsUnlocked"), object: nil, queue: .main) { _ in schedule() }
NSWorkspace.shared.notificationCenter.addObserver(
    forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { _ in schedule() }
NotificationCenter.default.addObserver(
    forName: NSApplication.didChangeScreenParametersNotification, object: nil, queue: .main) { _ in schedule() }

setvbuf(stdout, nil, _IOLBF, 0)
let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
app.run()
