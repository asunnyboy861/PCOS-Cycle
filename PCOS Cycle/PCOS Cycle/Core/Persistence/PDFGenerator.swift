import SwiftUI
import PDFKit

struct PDFGenerator {

    static func generateReport(from data: ReportData) -> Data? {
        let pageWidth: CGFloat = 612
        let pageHeight: CGFloat = 792
        let margin: CGFloat = 48

        let format = UIGraphicsImageRendererFormat()
        format.scale = 2.0
        format.opaque = false

        let renderer = UIGraphicsImageRenderer(size: CGSize(width: pageWidth, height: pageHeight), format: format)

        let pdfDocument = PDFDocument()
        let contentHeight = calculateContentHeight(data: data, pageWidth: pageWidth, margin: margin)

        let totalPages = max(1, Int(ceil(contentHeight / (pageHeight - margin * 2))))

        for pageIndex in 0..<totalPages {
            let image = renderer.image { ctx in
                drawPage(
                    data: data,
                    in: ctx.cgContext,
                    pageIndex: pageIndex,
                    totalPages: totalPages,
                    pageWidth: pageWidth,
                    pageHeight: pageHeight,
                    margin: margin
                )
            }

            if let pdfPage = PDFPage(image: image) {
                pdfDocument.insert(pdfPage, at: pageIndex)
            }
        }

        return pdfDocument.dataRepresentation()
    }

    private static func calculateContentHeight(data: ReportData, pageWidth: CGFloat, margin: CGFloat) -> CGFloat {
        var height: CGFloat = 120

        height += 50
        height += CGFloat(3) * 18 + 16

        if !data.symptomBreakdown.isEmpty {
            height += 40
            height += CGFloat(data.symptomBreakdown.count) * 18 + 8
        }

        if !data.lhTestBreakdown.isEmpty {
            height += 40
            height += CGFloat(data.lhTestBreakdown.count) * 18 + 8
        }

        if !data.cycleHistory.isEmpty {
            height += 40
            height += CGFloat(min(5, data.cycleHistory.count)) * 15 + 50
        }

        return height
    }

    private static func drawPage(
        data: ReportData,
        in context: CGContext,
        pageIndex: Int,
        totalPages: Int,
        pageWidth: CGFloat,
        pageHeight: CGFloat,
        margin: CGFloat
    ) {
        UIColor.white.setFill()
        context.fill(CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight))

        let titleFont = UIFont.boldSystemFont(ofSize: 22)
        let headerFont = UIFont.boldSystemFont(ofSize: 14)
        let bodyFont = UIFont.systemFont(ofSize: 12)
        let smallFont = UIFont.systemFont(ofSize: 10)

        let accentColor = UIColor(red: 0.16, green: 0.62, blue: 0.56, alpha: 1).cgColor

        var y: CGFloat = margin

        ("PCOS Cycle Tracker — Medical Data Report" as NSString).draw(
            at: CGPoint(x: margin, y: y),
            withAttributes: [.font: titleFont, .foregroundColor: UIColor.black]
        )
        y += 32

        ("Generated: \(data.generatedDate.formatted(date: .long, time: .shortened))" as NSString).draw(
            at: CGPoint(x: margin, y: y),
            withAttributes: [.font: smallFont, .foregroundColor: UIColor.secondaryLabel]
        )

        if totalPages > 1 {
            let pageIndicator = "Page \(pageIndex + 1) of \(totalPages)"
            let pageIndicatorSize = (pageIndicator as NSString).size(withAttributes: [.font: smallFont])
            (pageIndicator as NSString).draw(
                at: CGPoint(x: pageWidth - margin - pageIndicatorSize.width, y: y),
                withAttributes: [.font: smallFont, .foregroundColor: UIColor.secondaryLabel]
            )
        }
        y += 36

        context.setStrokeColor(accentColor)
        context.setLineWidth(2)
        context.move(to: CGPoint(x: margin, y: y))
        context.addLine(to: CGPoint(x: pageWidth - margin, y: y))
        context.strokePath()
        y += 24

        drawCycleOverview(data: data, headerFont: headerFont, bodyFont: bodyFont, smallFont: smallFont, margin: margin, contentWidth: pageWidth - margin * 2, y: &y)

        if !data.symptomBreakdown.isEmpty {
            y += 16
            drawSymptomSummary(data: data, headerFont: headerFont, bodyFont: bodyFont, smallFont: smallFont, margin: margin, contentWidth: pageWidth - margin * 2, y: &y)
        }

        if !data.lhTestBreakdown.isEmpty {
            y += 16
            drawLHTestSummary(data: data, headerFont: headerFont, bodyFont: bodyFont, smallFont: smallFont, margin: margin, contentWidth: pageWidth - margin * 2, y: &y)
        }

        if !data.cycleHistory.isEmpty {
            y += 16
            drawCycleHistory(data: data, headerFont: headerFont, bodyFont: bodyFont, smallFont: smallFont, margin: margin, contentWidth: pageWidth - margin * 2, y: &y)
        }

        let footerY = pageHeight - margin - 30
        context.setStrokeColor(UIColor.gray.cgColor)
        context.setLineWidth(0.5)
        context.move(to: CGPoint(x: margin, y: footerY - 10))
        context.addLine(to: CGPoint(x: pageWidth - margin, y: footerY - 10))
        context.strokePath()

        ("This report was auto-generated by PCOS Cycle Tracker. This is a data recording tool only and does not provide medical advice." as NSString).draw(
            at: CGPoint(x: margin, y: footerY),
            withAttributes: [
                .font: UIFont.systemFont(ofSize: 9),
                .foregroundColor: UIColor.lightGray
            ]
        )
    }

    private static func drawCycleOverview(
        data: ReportData,
        headerFont: UIFont,
        bodyFont: UIFont,
        smallFont: UIFont,
        margin: CGFloat,
        contentWidth: CGFloat,
        y: inout CGFloat
    ) {
        ("Cycle Overview" as NSString).draw(
            at: CGPoint(x: margin, y: y),
            withAttributes: [.font: headerFont, .foregroundColor: UIColor.darkGray]
        )
        y += 20

        let cycleStats = [
            "Total Cycles Logged: \(data.totalCycles)",
            "Average Cycle Length: \(data.averageCycleLength) days",
            "Average Period Length: \(data.averagePeriodLength) days"
        ]
        for stat in cycleStats {
            ("•  \(stat)" as NSString).draw(
                at: CGPoint(x: margin + 12, y: y),
                withAttributes: [.font: bodyFont, .foregroundColor: UIColor.label]
            )
            y += 18
        }
    }

    private static func drawSymptomSummary(
        data: ReportData,
        headerFont: UIFont,
        bodyFont: UIFont,
        smallFont: UIFont,
        margin: CGFloat,
        contentWidth: CGFloat,
        y: inout CGFloat
    ) {
        ("Symptom Summary" as NSString).draw(
            at: CGPoint(x: margin, y: y),
            withAttributes: [.font: headerFont, .foregroundColor: UIColor.darkGray]
        )
        y += 20

        for item in data.symptomBreakdown {
            let severityStr = String(format: "%.1f", item.avgSeverity)
            let text = "\(item.type.displayName): \(item.count) entries (avg severity: \(severityStr))"
            ("•  \(text)" as NSString).draw(
                at: CGPoint(x: margin + 12, y: y),
                withAttributes: [.font: bodyFont, .foregroundColor: UIColor.label]
            )
            y += 18
        }
    }

    private static func drawLHTestSummary(
        data: ReportData,
        headerFont: UIFont,
        bodyFont: UIFont,
        smallFont: UIFont,
        margin: CGFloat,
        contentWidth: CGFloat,
        y: inout CGFloat
    ) {
        ("LH Test Results" as NSString).draw(
            at: CGPoint(x: margin, y: y),
            withAttributes: [.font: headerFont, .foregroundColor: UIColor.darkGray]
        )
        y += 20

        for item in data.lhTestBreakdown {
            ("•  \(item.type.displayName): \(item.count)" as NSString).draw(
                at: CGPoint(x: margin + 12, y: y),
                withAttributes: [.font: bodyFont, .foregroundColor: UIColor.label]
            )
            y += 18
        }
    }

    private static func drawCycleHistory(
        data: ReportData,
        headerFont: UIFont,
        bodyFont: UIFont,
        smallFont: UIFont,
        margin: CGFloat,
        contentWidth: CGFloat,
        y: inout CGFloat
    ) {
        ("Recent Cycle History" as NSString).draw(
            at: CGPoint(x: margin, y: y),
            withAttributes: [.font: headerFont, .foregroundColor: UIColor.darkGray]
        )
        y += 20

        for entry in data.cycleHistory.prefix(5) {
            let startStr = entry.startDate?.formatted(date: .abbreviated, time: .omitted) ?? "?"
            let endStr = entry.endDate?.formatted(date: .abbreviated, time: .omitted) ?? "Ongoing"
            ("•  \(startStr) → \(endStr) (\(entry.periodLength)d period, \(entry.cycleLength)d cycle)" as NSString).draw(
                at: CGPoint(x: margin + 12, y: y),
                withAttributes: [.font: smallFont, .foregroundColor: UIColor.secondaryLabel]
            )
            y += 15
        }
    }
}
