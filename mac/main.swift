import AppKit

let kind = "KIND"
let store = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Application Support/SampleMacApp")
let file = store.appendingPathComponent("data.txt")
if kind == "old" {
    try! FileManager.default.createDirectory(at: store, withIntermediateDirectories: true)
    try! "version 1".write(to: file, atomically: true, encoding: .utf8)
}
if kind == "crash" { fatalError("crash at launch") }
if kind == "olddata", let text = try? String(contentsOf: file, encoding: .utf8), text != "version 2" {
    fatalError("cannot read \(text)")
}
let app = NSApplication.shared
app.setActivationPolicy(.regular)
let window = NSWindow(contentRect: NSRect(x: 200, y: 200, width: 400, height: 200), styleMask: [.titled], backing: .buffered, defer: false)
window.title = kind
window.makeKeyAndOrderFront(nil)
app.run()
