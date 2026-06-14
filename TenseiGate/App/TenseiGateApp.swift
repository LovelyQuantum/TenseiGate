import SwiftUI

@main
struct TenseiGateApp: App {
  @NSApplicationDelegateAdaptor(PlatformGate.self) private var platformGate

  var body: some Scene {
    WindowGroup {
      RootView()
        .frame(minWidth: 920, minHeight: 620)
    }
    .defaultSize(width: 1080, height: 720)
    .windowResizability(.contentMinSize)

    Settings {
      SettingsView()
        .frame(minWidth: 520, minHeight: 360)
    }
  }
}
