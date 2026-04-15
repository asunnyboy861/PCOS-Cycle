import SwiftUI
import Charts

struct LHTestTrendChart: View {
    let lhTests: [LHTestResult]

    var body: some View {
        let chartData = prepareChartData()

        if chartData.isEmpty {
            EmptyChartState(message: "No LH tests recorded")
        } else {
            Chart(chartData) { item in
                LineMark(
                    x: .value("Date", item.date),
                    y: .value("Level", item.level)
                )
                .foregroundStyle(Color.themeOceanBlue)
                .lineStyle(StrokeStyle(lineWidth: 2))

                PointMark(
                    x: .value("Date", item.date),
                    y: .value("Level", item.level)
                )
                .foregroundStyle(item.color)
                .symbolSize(60)
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: 7)) { value in
                    AxisGridLine()
                    AxisValueLabel {
                        if let date = value.as(Date.self) {
                            Text(date.formatted(date: .abbreviated, time: .omitted))
                                .font(.caption2)
                        }
                    }
                }
            }
            .chartYScale(domain: 0...4)
            .chartYAxis {
                AxisMarks(values: [0, 1, 2, 3, 4]) { value in
                    AxisGridLine()
                    AxisValueLabel {
                        if let level = value.as(Int.self) {
                            Text(levelName(level))
                                .font(.caption2)
                        }
                    }
                }
            }
            .frame(height: 180)
        }
    }

    private func prepareChartData() -> [LHChartData] {
        lhTests
            .sorted { ($0.testDate ?? .distantPast) < ($1.testDate ?? .distantPast) }
            .suffix(30)
            .compactMap { test in
                guard let date = test.testDate,
                      let resultType = LHTestResultType(rawValue: test.result ?? "") else {
                    return nil
                }
                return LHChartData(
                    date: date,
                    level: resultType.numericValue,
                    color: resultType.color
                )
            }
    }

    private func levelName(_ level: Int) -> String {
        switch level {
        case 1: return "Neg"
        case 2: return "Weak +"
        case 3: return "Strong +"
        default: return ""
        }
    }
}

private struct LHChartData: Identifiable {
    let id = UUID()
    let date: Date
    let level: Int
    let color: Color
}

private struct EmptyChartState: View {
    let message: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.largeTitle)
                .foregroundColor(.secondary.opacity(0.5))
            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(height: 180)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    LHTestTrendChart(lhTests: [])
        .padding()
}
