import SwiftUI
import CoreData
import PDFKit

struct ReportsView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var viewModel: AnalyticsViewModel
    @State private var isGenerating = false
    @State private var showShareSheet = false
    @State private var pdfData: Data?

    init() {
        let context = PersistenceController.shared.container.viewContext
        _viewModel = State(initialValue: AnalyticsViewModel(context: context))
    }

    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.sectionSpacing) {
                    ReportSummaryView(data: viewModel.reportData)
                        .fadeSlideIn(delay: 0)

                    generateButtonSection
                        .fadeSlideIn(delay: 0.1)

                    disclaimerSection
                        .fadeSlideIn(delay: 0.2)
                }
                .padding(.horizontal, Theme.screenPadding)
            }
            .background(Color.themeBackground.ignoresSafeArea())
            .navigationTitle("Reports")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    exportMenu
                }
            }
            .sheet(isPresented: $showShareSheet) {
                if let data = pdfData {
                    ShareSheet(activityItems: [data])
                }
            }
        }
    }

    private var generateButtonSection: some View {
        Button(action: generatePDF) {
            HStack(spacing: 8) {
                if isGenerating {
                    ProgressView()
                        .tint(.white)
                } else {
                    Image(systemName: "doc.text.fill")
                }
                Text(isGenerating ? "Generating..." : "Generate Medical Report (PDF)")
                    .fontWeight(.semibold)
            }
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.buttonHeight)
            .background(isGenerating ? Color.gray : Color.themeAccent)
            .cornerRadius(12)
        }
        .disabled(isGenerating)
        .animation(.easeInOut(duration: 0.2), value: isGenerating)
    }

    private var disclaimerSection: some View {
        CardContainer {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "cross.case.fill")
                    .font(.title3)
                    .foregroundColor(Color.warningYellow)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Medical Disclaimer")
                        .font(.subheadline.weight(.semibold))

                    Text("This app is a data recording tool only. It does not provide medical advice, diagnosis, or treatment recommendations. Always consult a qualified healthcare provider for medical decisions.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineSpacing(4)
                }
            }
        }
    }

    private var exportMenu: some View {
        Menu {
            Button(action: generatePDF) {
                Label("Export as PDF", systemImage: "doc.fill")
            }

            Button(action: exportCSV) {
                Label("Export as CSV", systemImage: "tablecells")
            }
        } label: {
            Image(systemName: "square.and.arrow.up")
                .font(.body)
                .foregroundColor(Color.themeAccent)
        }
    }

    private func exportCSV() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let dateString = dateFormatter.string(from: Date())
        let filename = "cycles_export_\(dateString)"
        let csv = DataExporter.exportCyclesToCSV(cycles: viewModel.cycles)
        DataExporter.shareCSV(content: csv, filename: filename)
    }

    func generatePDF() {
        isGenerating = true
        DispatchQueue.global(qos: .userInitiated).asyncAfter(deadline: .now() + 0.5) {
            let reportData = self.viewModel.reportData
            let pdf = PDFGenerator.generateReport(from: reportData)

            DispatchQueue.main.async {
                self.isGenerating = false
                if let pdf = pdf {
                    self.pdfData = pdf
                    self.showShareSheet = true
                }
            }
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    ReportsView()
}