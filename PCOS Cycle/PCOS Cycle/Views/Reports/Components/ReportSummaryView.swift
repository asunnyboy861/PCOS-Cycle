import SwiftUI

struct ReportSummaryView: View {
    let data: ReportData

    var body: some View {
        VStack(spacing: Theme.sectionSpacing) {
            cycleOverviewSection
            cycleLengthChartSection
            symptomSummarySection
            symptomFrequencyChartSection
            lhTestSection
            lhTestTrendChartSection
        }
    }

    private var cycleOverviewSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: 14) {
                Text("Cycle Overview")
                    .sectionHeaderStyle()

                HStack(spacing: 12) {
                    MetricCard(value: "\(data.totalCycles)", label: "Total Cycles", icon: "calendar", color: Color.themeTeal)
                    MetricCard(value: "\(data.averageCycleLength)d", label: "Avg Cycle", icon: "arrow.clockwise", color: Color.themeOceanBlue)
                    MetricCard(value: "\(data.averagePeriodLength)d", label: "Avg Period", icon: "drop.fill", color: Color.themeCoral)
                }
            }
        }
    }

    private var cycleLengthChartSection: some View {
        ChartContainer(title: "Cycle Length Trends", subtitle: "Last 6 cycles") {
            CycleLengthChart(cycles: data.cycles)
        }
    }

    private var symptomSummarySection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("Symptom Summary")
                        .sectionHeaderStyle()
                    Spacer()
                    Text("\(data.totalSymptoms) total")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                if data.symptomBreakdown.isEmpty {
                    Text("No symptoms recorded yet.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                } else {
                    ForEach(data.symptomBreakdown.prefix(6), id: \.type) { item in
                        SymptomRow(type: item.type, count: item.count, avgSeverity: item.avgSeverity)
                    }
                }
            }
        }
    }

    private var symptomFrequencyChartSection: some View {
        ChartContainer(title: "Symptom Frequency", subtitle: "By type") {
            SymptomFrequencyChart(symptomBreakdown: data.symptomBreakdown)
        }
    }

    private var lhTestSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("LH Test Results")
                        .sectionHeaderStyle()
                    Spacer()
                    Text("\(data.totalLHTests) total")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                if data.lhTestBreakdown.isEmpty {
                    Text("No LH tests recorded yet.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                } else {
                    ForEach(data.lhTestBreakdown, id: \.type) { item in
                        HStack(spacing: 10) {
                            Image(systemName: item.type.icon)
                                .foregroundColor(item.type.color)

                            Text(item.type.displayName)
                                .font(.subheadline.weight(.medium))

                            Spacer()

                            Text("\(item.count)")
                                .font(.subheadline.bold())
                                .foregroundColor(item.type.color)

                            ProgressView(value: Double(item.count), total: Double(max(data.totalLHTests, 1)))
                                .tint(item.type.color)
                                .frame(width: 80)
                        }
                    }
                }
            }
        }
    }

    private var lhTestTrendChartSection: some View {
        ChartContainer(title: "LH Test Trend", subtitle: "Last 30 days") {
            LHTestTrendChart(lhTests: data.lhTests)
        }
    }
}

private struct MetricCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
            Text(value)
                .font(.title2.bold())
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

private struct SymptomRow: View {
    let type: SymptomType
    let count: Int
    let avgSeverity: Double

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle().fill(type.color.opacity(0.15)).frame(width: 32, height: 32)
                Image(systemName: type.icon).font(.subheadline).foregroundColor(type.color)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(type.displayName)
                    .font(.subheadline.weight(.medium))
                SeverityStarView(severity: Int(avgSeverity.rounded()), starSize: 10)
            }

            Spacer()

            Text("\(count)")
                .font(.subheadline.bold())
                .foregroundColor(Color.themeAccent)
        }
    }
}