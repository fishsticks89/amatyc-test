// Usage: swift click.swift X Y   (X,Y in window points, origin top-left of the HP Prime window)
// Needs Accessibility permission to post mouse events.
import AppKit
import CoreGraphics

let args = CommandLine.arguments
guard args.count == 3, let x = Double(args[1]), let y = Double(args[2]) else {
    print("usage: click.swift X Y"); exit(2)
}
guard let app = NSWorkspace.shared.runningApplications.first(where: { $0.localizedName == "HP Prime" }) else {
    print("HP Prime not running"); exit(1)
}
app.activate()
usleep(300_000)
let wins = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as! [[String: Any]]
guard let w = wins.first(where: { ($0["kCGWindowOwnerPID"] as? Int) == Int(app.processIdentifier) }),
      let b = w["kCGWindowBounds"] as? [String: Double] else { print("no window"); exit(1) }
let p = CGPoint(x: b["X"]! + x, y: b["Y"]! + y)
for t in [CGEventType.mouseMoved, .leftMouseDown, .leftMouseUp] {
    let e = CGEvent(mouseEventSource: nil, mouseType: t, mouseCursorPosition: p, mouseButton: .left)!
    e.post(tap: .cghidEventTap)
    usleep(60_000)
}
