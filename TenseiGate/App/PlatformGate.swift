import AppKit
import TenseiSystem

@MainActor
final class PlatformGate: NSObject, NSApplicationDelegate {
  func applicationDidFinishLaunching(_ notification: Notification) {
    let validation = PlatformSupport.currentValidation()

    guard validation.isSupported else {
      let alert = NSAlert()
      alert.messageText = "Unsupported Mac"
      alert.informativeText = validation.failureReason ?? "TenseiGate requires an Apple Silicon Mac running macOS 15 or later."
      alert.alertStyle = .critical
      alert.runModal()
      NSApp.terminate(nil)
      return
    }
  }
}
