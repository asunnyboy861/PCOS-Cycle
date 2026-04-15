import SwiftUI

extension Color {
    // MARK: - Primary Colors
    static var themeAccent: Color {
        ThemeManager.shared.selectedAccent.accentColor
    }

    // MARK: - Background Colors (Dark Mode Ready)
    static let themeBackground = Color(.systemGroupedBackground)
    static let themeCard = Color(.secondarySystemBackground)

    // MARK: - Semantic Text Colors (Dark Mode Ready)
    static var themeText: Color {
        Color(.label)
    }

    static var themeSecondaryText: Color {
        Color(.secondaryLabel)
    }

    // MARK: - Feature Colors (Consistent across modes)
    static let themeTeal = Color(red: 0.16, green: 0.62, blue: 0.56)
    static let themeCoral = Color(red: 0.91, green: 0.44, blue: 0.32)
    static let themeLavender = Color(red: 0.49, green: 0.43, blue: 0.63)
    static let themeOceanBlue = Color(red: 0.27, green: 0.48, blue: 0.62)
    static let themeSageGreen = Color(red: 0.35, green: 0.55, blue: 0.46)

    // MARK: - Status Colors
    static let successGreen = Color(red: 0.16, green: 0.65, blue: 0.28)
    static let warningYellow = Color(red: 1.0, green: 0.76, blue: 0.03)
    static let errorRed = Color(red: 0.86, green: 0.21, blue: 0.27)
    static let infoBlue = Color(red: 0.09, green: 0.64, blue: 0.72)
}

enum Theme {
    static let cornerRadius: CGFloat = 12
    static let shadowRadius: CGFloat = 2
    static let sectionSpacing: CGFloat = 24
    static let itemSpacing: CGFloat = 8
    static let screenPadding: CGFloat = 16
    static let cardPadding: CGFloat = 16
    static let buttonHeight: CGFloat = 48
    static let animationDuration: Double = 0.3
}