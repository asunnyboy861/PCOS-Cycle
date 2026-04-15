import SwiftUI
import Charts

struct CycleLengthChart: View {
    let cycles: [CycleEntry]

    var body: some View {
        let chartData = prepareChartData()

        if chartData.isEmpty {
            EmptyChartState(message: "Not enough cycle data")
        } else {
            Chart(chartData) { item in
                BarMark(
                    x: .value("Cycle", item.cycleNumber),
                    y: .value("Days", item.length)
                )
                .foregroundStyle(Color.themeAccent.gradient)
                .cornerRadius(4)
            }
            .chartXAxis {
                AxisMarks(values: .automatic) { value in
                    AxisGridLine()
                    AxisValueLabel {
                        if let cycleNum = value.as(Int.self) {
                            Text("#\(cycleNum)")
                                .font(.caption2)
                        }
                    }
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .chartYScale(domain: 0...45)
            .frame(height: 180)
        }
    }

    private func prepareChartData() -> [CycleChartData] {
        let recentCycles = cycles
            .filter { $0.endDate != nil }
            .suffix(6)
            .reversed()

        return recentCycles.enumerated().map { index, cycle in
            CycleChartData(
                cycleNumber: index + 1,
                length: Int(cycle.cycleLength)
            )
        }
    }
}

private struct CycleChartData: Identifiable {
    let id = UUID()
    let cycleNumber: Int
    let length: Int
}

private struct EmptyChartState: View {
    let message: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "chart.bar.xaxis")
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
    CycleLengthChart(cycles: [])
        .padding()
}
