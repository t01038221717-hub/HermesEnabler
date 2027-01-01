import SwiftUI

struct HermesRadialDiagnosticsView: View {
    @State private var report: RadialReport?
    @State private var exportURL: URL?
    @State private var errorMessage: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("Hermès Radial").font(.headline)
                Text("Read-only diagnostics").font(.caption)
                Button("Run Diagnostics") {
                    let result = HermesRadialDiagnostics.run()
                    report = result
                    do {
                        exportURL = try HermesRadialDiagnostics.exportJSON(result)
                        errorMessage = nil
                    } catch {
                        exportURL = nil
                        errorMessage = error.localizedDescription
                    }
                }
                if let report {
                    ForEach(report.checks) { check in
                        VStack(alignment: .leading, spacing: 3) {
                            Text(check.id).font(.headline)
                            Text(check.status.rawValue).font(.caption)
                            Text(check.value).font(.caption)
                            Text(check.detail).font(.caption2)
                        }
                        .padding(.vertical, 3)
                    }
                }
                if let exportURL {
                    ShareLink(item: exportURL) { Text("Export JSON") }
                }
                if let errorMessage {
                    Text(errorMessage).font(.caption).foregroundStyle(.red)
                }
            }.padding()
        }
        .navigationTitle("Radial Diagnostics")
    }
}
