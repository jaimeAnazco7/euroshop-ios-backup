import SwiftUI
import UIKit
import DesignSystem

/// Single appointment row card — Figma `appointmentcard`.
struct AppointmentHistoryCardView: View {
    let item: AppointmentHistoryItem
    @Environment(\.theme) private var theme

    private enum Asset {
        static let iconCalendar = "AppointmentHistoryIconCalendar"
        static let iconClock = "AppointmentHistoryIconClock"
        static let iconLocation = "AppointmentHistoryIconLocation"
    }

    private enum FigmaColor {
        static let appointmentNumber = Color(hex: "#142746")
        static let badgeBackground = Color(hex: "#28303F")
        static let cardHeaderBackground = Color(hex: "#F2F2F2")
        static let cardBorder = Color(hex: "#E5E7EB")
        static let rowText = Color(hex: "#404649")
        static let vehiclePrefix = Color(hex: "#404649")
    }

    private enum Metrics {
        static let cardRadius: CGFloat = 14
        static let badgeRadius: CGFloat = 14
        static let rowIconSize: CGFloat = 20
    }

    var body: some View {
        VStack(spacing: 0) {
            headerRow
            VStack(alignment: .leading, spacing: 12) {
                infoRow(icon: Asset.iconCalendar, text: item.dateLabel)
                infoRow(icon: Asset.iconClock, text: item.timeLabel)
                infoRow(icon: Asset.iconLocation, text: item.locationLabel)
                vehicleRow
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
        }
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
                .stroke(FigmaColor.cardBorder, lineWidth: 1)
        )
    }

    private var headerRow: some View {
        HStack {
            Text("Nº Cita: \(item.appointmentNumber)")
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 16))
                .foregroundStyle(FigmaColor.appointmentNumber)
            Spacer(minLength: 8)
            Text(item.statusLabel)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 14))
                .foregroundStyle(theme.colors.background)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(FigmaColor.badgeBackground)
                .clipShape(Capsule())
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FigmaColor.cardHeaderBackground)
    }

    private func infoRow(icon: String, text: String) -> some View {
        HStack(spacing: 10) {
            catalogIcon(icon, size: Metrics.rowIconSize)
                .foregroundStyle(FigmaColor.rowText)
            Text(text)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .foregroundStyle(FigmaColor.rowText)
        }
    }

    private var vehicleRow: some View {
        HStack(spacing: 0) {
            Text("Vehículo: ")
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .fontWeight(.bold)
                .foregroundStyle(FigmaColor.vehiclePrefix)
            Text(item.vehicleLabel)
                .font(.custom(TypographyTokens.FontName.din2014Regular, size: 15))
                .foregroundStyle(FigmaColor.rowText)
        }
    }

    @ViewBuilder
    private func catalogIcon(_ name: String, size: CGFloat) -> some View {
        if UIImage(named: name) != nil {
            Image(name)
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: size, height: size)
        } else {
            Image(systemName: "circle")
                .font(.system(size: size * 0.5))
        }
    }
}
