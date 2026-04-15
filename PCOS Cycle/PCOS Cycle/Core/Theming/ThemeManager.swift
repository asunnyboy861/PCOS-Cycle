import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }

    var icon: String {
        switch self {
        case .system: return "circle.lefthalf.filled.righthalf.filled"
        case .light: return "sun.max.fill"
        case .dark: return "moon.fill"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

enum AccentTheme: String, CaseIterable, Identifiable {
    case teal = "Teal"
    case coral = "Coral"
    case lavender = "Lavender"
    case oceanBlue = "Ocean Blue"
    case sageGreen = "Sage Green"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .teal: return "Teal"
        case .coral: return "Coral"
        case .lavender: return "Lavender"
        case .oceanBlue: return "Ocean Blue"
        case .sageGreen: return "Sage Green"
        }
    }

    var accentColor: Color {
        switch self {
        case .teal: Color.themeTeal
        case .coral: Color.themeCoral
        case .lavender: Color.themeLavender
        case .oceanBlue: Color.themeOceanBlue
        case .sageGreen: Color.themeSageGreen
        }
    }

    var icon: String {
        switch self {
        case .teal: return "drop.fill"
        case .coral: return "flame.fill"
        case .lavender: return "sparkles"
        case .oceanBlue: return "water.waves"
        case .sageGreen: return "leaf.fill"
        }
    }
}

@Observable
final class ThemeManager {
    static let shared = ThemeManager()

    var selectedTheme: AppTheme {
        didSet {
            UserDefaults.standard.set(selectedTheme.rawValue, forKey: "selected_app_theme")
        }
    }

    var selectedAccent: AccentTheme {
        didSet {
            UserDefaults.standard.set(selectedAccent.rawValue, forKey: "selected_accent_theme")
        }
    }

    init() {
        let themeRaw = UserDefaults.standard.string(forKey: "selected_app_theme") ?? AppTheme.system.rawValue
        selectedTheme = AppTheme(rawValue: themeRaw) ?? .system

        let accentRaw = UserDefaults.standard.string(forKey: "selected_accent_theme") ?? AccentTheme.teal.rawValue
        selectedAccent = AccentTheme(rawValue: accentRaw) ?? .teal
    }

    var accentColor: Color {
        selectedAccent.accentColor
    }
}