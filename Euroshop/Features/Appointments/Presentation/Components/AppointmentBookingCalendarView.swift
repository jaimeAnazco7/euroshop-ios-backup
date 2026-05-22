import SwiftUI
import DesignSystem

/// Month grid calendar for the booking wizard (Figma "Agendar Cita - 2").
struct AppointmentBookingCalendarView: View {
    @Binding var displayedMonth: Date
    @Binding var selectedDay: AppointmentDaySelection?
    let onPreviousMonth: () -> Void
    let onNextMonth: () -> Void

    @Environment(\.theme) private var theme

    private enum FigmaColor {
        static let monthTitle = Color(hex: "#2A394F")
        static let weekday = Color(hex: "#898D9E")
        static let dayText = Color(hex: "#404649")
        static let dayMuted = Color(hex: "#B0B4C0")
        static let selectedFill = Color(hex: "#131313")
        static let cardBorder = Color(hex: "#EDF1F7")
    }

    private enum Metrics {
        static let cellSize: CGFloat = 32
        static let cardRadius: CGFloat = 8
    }

    private let weekdaySymbols = ["M", "T", "W", "T", "F", "S", "S"]
    private var calendar: Calendar {
        var cal = Calendar(identifier: .gregorian)
        cal.firstWeekday = 2
        return cal
    }

    var body: some View {
        VStack(spacing: 16) {
            monthHeader
            weekdayHeader
            dayGrid
        }
        .padding(16)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
                .stroke(FigmaColor.cardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 0)
    }

    private var monthHeader: some View {
        HStack {
            monthNavButton(iconAsset: Asset.iconPrevious, systemName: "chevron.left", action: onPreviousMonth)
            Spacer()
            Text(monthTitle.uppercased())
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 18))
                .foregroundStyle(FigmaColor.monthTitle)
            Spacer()
            monthNavButton(iconAsset: Asset.iconNext, systemName: "chevron.right", action: onNextMonth)
        }
    }

    private var monthTitle: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "es_PE")
        formatter.dateFormat = "LLLL"
        return formatter.string(from: displayedMonth)
    }

    private var weekdayHeader: some View {
        HStack(spacing: 0) {
            ForEach(weekdaySymbols, id: \.self) { symbol in
                Text(symbol)
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(FigmaColor.weekday)
                    .frame(maxWidth: .infinity)
            }
        }
    }

    private var dayGrid: some View {
        let days = monthGridDays()
        let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)
        return LazyVGrid(columns: columns, spacing: 8) {
            ForEach(days) { item in
                dayCell(item)
            }
        }
    }

    private func dayCell(_ item: CalendarDayItem) -> some View {
        let isSelected = selectedDay.map { selection in
            item.isCurrentMonth
                && item.year == selection.year
                && item.month == selection.month
                && item.day == selection.day
        } ?? false

        return Button {
            guard item.isCurrentMonth else { return }
            selectedDay = AppointmentDaySelection(year: item.year, month: item.month, day: item.day)
        } label: {
            ZStack {
                if isSelected {
                    Circle()
                        .fill(FigmaColor.selectedFill)
                        .frame(width: Metrics.cellSize, height: Metrics.cellSize)
                }
                Text("\(item.day)")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(
                        isSelected
                            ? theme.colors.background
                            : (item.isCurrentMonth ? FigmaColor.dayText : FigmaColor.dayMuted)
                    )
            }
            .frame(height: Metrics.cellSize)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
        .disabled(!item.isCurrentMonth)
    }

    @ViewBuilder
    private func monthNavButton(iconAsset: String, systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            if UIImage(named: iconAsset) != nil {
                Image(iconAsset)
                    .resizable()
                    .renderingMode(.template)
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(FigmaColor.monthTitle)
            } else {
                Image(systemName: systemName)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(FigmaColor.monthTitle)
            }
        }
        .buttonStyle(.plain)
        .frame(width: 32, height: 32)
    }

    private func monthGridDays() -> [CalendarDayItem] {
        let components = calendar.dateComponents([.year, .month], from: displayedMonth)
        guard let year = components.year, let month = components.month,
              let range = calendar.range(of: .day, in: .month, for: displayedMonth),
              let firstOfMonth = calendar.date(from: DateComponents(year: year, month: month, day: 1))
        else { return [] }

        let weekdayOffset = (calendar.component(.weekday, from: firstOfMonth) - calendar.firstWeekday + 7) % 7
        var items: [CalendarDayItem] = []

        if weekdayOffset > 0, let previousMonth = calendar.date(byAdding: .month, value: -1, to: firstOfMonth),
           let previousRange = calendar.range(of: .day, in: .month, for: previousMonth) {
            let prevYear = calendar.component(.year, from: previousMonth)
            let prevMonth = calendar.component(.month, from: previousMonth)
            let startDay = previousRange.count - weekdayOffset + 1
            for day in startDay...previousRange.count {
                items.append(CalendarDayItem(year: prevYear, month: prevMonth, day: day, isCurrentMonth: false))
            }
        }

        for day in range {
            items.append(CalendarDayItem(year: year, month: month, day: day, isCurrentMonth: true))
        }

        let trailing = (7 - (items.count % 7)) % 7
        if trailing > 0, let nextMonth = calendar.date(byAdding: .month, value: 1, to: firstOfMonth) {
            let nextYear = calendar.component(.year, from: nextMonth)
            let nextMonthNum = calendar.component(.month, from: nextMonth)
            for day in 1...trailing {
                items.append(CalendarDayItem(year: nextYear, month: nextMonthNum, day: day, isCurrentMonth: false))
            }
        }

        return items
    }

    private enum Asset {
        static let iconPrevious = "AppointmentBookingIconCalendarPrevious"
        static let iconNext = "AppointmentBookingIconCalendarNext"
    }
}

private struct CalendarDayItem: Identifiable {
    let year: Int
    let month: Int
    let day: Int
    let isCurrentMonth: Bool

    var id: String { "\(year)-\(month)-\(day)-\(isCurrentMonth)" }
}
