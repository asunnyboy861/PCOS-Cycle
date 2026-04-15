import SwiftUI

struct CalendarGridView: View {
    @Binding var selectedDate: Date
    let cycles: [CycleEntry]
    var symptomDates: [Date] = []

    private var monthDates: [Date] { CycleCalculator.generateMonthDates(for: selectedDate) }
    private var firstWeekday: Int { Calendar.current.component(.weekday, from: selectedDate.startOfMonth) - 1 }
    private var symptomDateSet: Set<Date> {
        Set(symptomDates.map { $0.startOfDay })
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 0) {
                ForEach(["S", "M", "T", "W", "T", "F", "S"], id: \.self) { day in
                    Text(day)
                        .font(.caption2.weight(.medium))
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.bottom, 8)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                ForEach(0..<firstWeekday, id: \.self) { _ in
                    Color.clear.frame(height: 40)
                }

                ForEach(monthDates, id: \.self) { date in
                    DayCell(
                        date: date,
                        isSelected: date.startOfDay == selectedDate.startOfDay,
                        cycles: cycles,
                        hasSymptom: symptomDateSet.contains(date.startOfDay)
                    )
                    .onTapGesture { withAnimation(.easeInOut(duration: 0.15)) { selectedDate = date } }
                }

                let totalCells = firstWeekday + monthDates.count
                let remainingCells = (7 - (totalCells % 7)) % 7
                ForEach(0..<remainingCells, id: \.self) { _ in
                    Color.clear.frame(height: 40)
                }
            }
            .padding(Theme.cardPadding)
        }
    }
}

private struct DayCell: View {
    let date: Date
    let isSelected: Bool
    let cycles: [CycleEntry]
    var hasSymptom: Bool = false

    private var status: PeriodStatus? { CycleCalculator.periodStatus(for: date, cycles: cycles) }
    private var isToday: Bool { date.startOfDay == Date().startOfDay }

    var body: some View {
        ZStack {
            if let status {
                switch status {
                case .periodStart:
                    Circle()
                        .fill(Color.themeCoral)
                        .frame(width: 32, height: 32)
                case .periodEnd:
                    Circle()
                        .strokeBorder(Color.themeCoral, lineWidth: 1.5)
                        .frame(width: 32, height: 32)
                    Circle()
                        .fill(Color.themeCoral.opacity(0.3))
                        .frame(width: 32, height: 32)
                case .inPeriod:
                    Circle()
                        .fill(Color.themeCoral.opacity(0.3))
                        .frame(width: 32, height: 32)
                }
            } else if hasSymptom {
                Circle()
                    .fill(Color.themeCoral.opacity(0.2))
                    .frame(width: 32, height: 32)
            }

            if isToday && status == nil && !hasSymptom {
                Circle()
                    .strokeBorder(Color.themeAccent, lineWidth: 1.5)
                    .frame(width: 32, height: 32)
            } else if isSelected && status == nil {
                Circle()
                    .fill(Color.themeAccent.opacity(0.15))
                    .frame(width: 34, height: 34)
            }

            Text("\(Calendar.current.component(.day, from: date))")
                .font(.subheadline.weight(isSelected || status != nil ? .semibold : .regular))
                .foregroundColor(foregroundColor)
        }
        .frame(height: 40)
    }

    private var foregroundColor: Color {
        if let status {
            switch status {
            case .periodStart: return .white
            case .periodEnd: return Color.themeCoral
            case .inPeriod: return Color.themeCoral.opacity(0.7)
            }
        }
        return isToday ? Color.themeAccent : .primary
    }
}