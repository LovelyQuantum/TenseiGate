import SwiftUI
import TenseiCore
import TenseiDesign

struct LibraryView: View {
  let records: [AppRecord]

  var body: some View {
    Group {
      if records.isEmpty {
        ContentUnavailableView(
          "No Apps",
          systemImage: "square.grid.2x2",
          description: Text("Imported apps will appear here.")
        )
      } else {
        ScrollView {
          LazyVGrid(columns: [GridItem(.adaptive(minimum: 220), spacing: 16)], spacing: 16) {
            ForEach(records) { record in
              AppRecordCard(record: record)
            }
          }
          .padding(24)
        }
        .tenseiScrollEdgeEffects()
      }
    }
  }
}

private struct AppRecordCard: View {
  let record: AppRecord

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      Image(systemName: "app.dashed")
        .font(.system(size: 32, weight: .medium))
        .foregroundStyle(.secondary)

      VStack(alignment: .leading, spacing: 4) {
        Text(record.displayName)
          .font(.headline)
          .lineLimit(1)

        if let bundleIdentifier = record.bundleIdentifier {
          Text(bundleIdentifier)
            .font(.caption)
            .foregroundStyle(.secondary)
            .lineLimit(1)
        }
      }
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(16)
    .tenseiGlassSurface(cornerRadius: 12)
  }
}

struct SourcesView: View {
  var body: some View {
    ContentUnavailableView(
      "No IPA Sources",
      systemImage: "tray.and.arrow.down",
      description: Text("Source management is reserved for the installation workflow.")
    )
  }
}
