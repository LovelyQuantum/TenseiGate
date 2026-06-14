import SwiftUI
import TenseiDesign
import TenseiSystem

struct SettingsView: View {
  private let validation = PlatformSupport.currentValidation()

  var body: some View {
    Form {
      Section("Platform") {
        LabeledContent("Architecture", value: validation.isAppleSilicon ? "Apple Silicon" : "Unsupported")
        LabeledContent("Minimum macOS", value: validation.isMinimumMacOSSatisfied ? "Satisfied" : "Requires macOS 15+")
        LabeledContent("Runtime", value: validation.isSupported ? "Supported" : "Unsupported")
      }

      Section("Appearance") {
        LabeledContent("Default style", value: validation.supportsLiquidGlass ? "Liquid Glass" : "Material fallback")
        LabeledContent("Glass layer", value: "Navigation and controls")
      }
    }
    .formStyle(.grouped)
    .padding()
    .tenseiWindowBackground()
  }
}
