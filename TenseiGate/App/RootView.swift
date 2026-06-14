import SwiftUI
import TenseiCore
import TenseiDesign
import TenseiSystem

struct RootView: View {
  @State private var selection: SidebarItem? = .library
  @State private var records: [AppRecord] = []

  private let libraryStore = AppLibraryStore()

  var body: some View {
    NavigationSplitView {
      List(selection: $selection) {
        Section("Library") {
          ForEach(SidebarItem.primaryItems) { item in
            Label(item.title, systemImage: item.symbolName)
              .tag(item)
          }
        }

        Section("System") {
          ForEach(SidebarItem.systemItems) { item in
            Label(item.title, systemImage: item.symbolName)
              .tag(item)
          }
        }
      }
      .navigationSplitViewColumnWidth(min: 200, ideal: 240)
    } detail: {
      detailView
        .navigationTitle((selection ?? .library).title)
        .toolbar {
          ToolbarItemGroup(placement: .primaryAction) {
            Button {
            } label: {
              Label("Import", systemImage: "square.and.arrow.down")
            }
            .disabled(true)
            .help("Import IPA")

            Button {
            } label: {
              Label("Refresh", systemImage: "arrow.clockwise")
            }
            .disabled(true)
            .help("Refresh")
          }
        }
    }
    .task {
      records = await libraryStore.list()
    }
    .tenseiWindowBackground()
  }

  @ViewBuilder
  private var detailView: some View {
    switch selection ?? .library {
    case .library:
      LibraryView(records: records)
    case .sources:
      SourcesView()
    case .settings:
      SettingsView()
    }
  }
}

private enum SidebarItem: String, CaseIterable, Identifiable, Hashable {
  case library
  case sources
  case settings

  static let primaryItems: [SidebarItem] = [.library, .sources]
  static let systemItems: [SidebarItem] = [.settings]

  var id: String { rawValue }

  var title: String {
    switch self {
    case .library:
      "Apps"
    case .sources:
      "IPA Sources"
    case .settings:
      "Settings"
    }
  }

  var symbolName: String {
    switch self {
    case .library:
      "square.grid.2x2"
    case .sources:
      "tray.and.arrow.down"
    case .settings:
      "gearshape"
    }
  }
}
