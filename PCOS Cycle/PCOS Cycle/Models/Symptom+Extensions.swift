import Foundation
import SwiftUI

enum SymptomType: String, CaseIterable, Identifiable, Codable {
    case hirsutism
    case acne
    case weightChange
    case moodSwings
    case hairLoss
    case darkSkinPatches

    case fatigue
    case bloating
    case pelvicPain
    case sleepChanges
    case cravings
    case breastTenderness
    case anxiety
    case headaches

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .hirsutism: return "Hirsutism"
        case .acne: return "Acne"
        case .weightChange: return "Weight Change"
        case .moodSwings: return "Mood Swings"
        case .hairLoss: return "Hair Loss"
        case .darkSkinPatches: return "Dark Skin Patches"
        case .fatigue: return "Fatigue"
        case .bloating: return "Bloating"
        case .pelvicPain: return "Pelvic Pain"
        case .sleepChanges: return "Sleep Changes"
        case .cravings: return "Cravings"
        case .breastTenderness: return "Breast Tenderness"
        case .anxiety: return "Anxiety"
        case .headaches: return "Headaches"
        }
    }

    var shortName: String {
        switch self {
        case .hirsutism: return "Hirsutism"
        case .acne: return "Acne"
        case .weightChange: return "Weight"
        case .moodSwings: return "Mood"
        case .hairLoss: return "Hair Loss"
        case .darkSkinPatches: return "Patches"
        case .fatigue: return "Fatigue"
        case .bloating: return "Bloating"
        case .pelvicPain: return "Pelvic"
        case .sleepChanges: return "Sleep"
        case .cravings: return "Cravings"
        case .breastTenderness: return "Breast"
        case .anxiety: return "Anxiety"
        case .headaches: return "Headache"
        }
    }

    var icon: String {
        switch self {
        case .hirsutism: return "person.fill"
        case .acne: return "face.fill"
        case .weightChange: return "scalemass.fill"
        case .moodSwings: return "brain.head.profile.fill"
        case .hairLoss: return "person.crop.circle.fill"
        case .darkSkinPatches: return "circle.grid.3x3.fill"
        case .fatigue: return "battery.25percent"
        case .bloating: return "circle.dotted"
        case .pelvicPain: return "hand.raised.fill"
        case .sleepChanges: return "moon.zzz.fill"
        case .cravings: return "flame.fill"
        case .breastTenderness: return "heart.fill"
        case .anxiety: return "bolt.heart.fill"
        case .headaches: return "waveform.path.ecg"
        }
    }

    var color: Color {
        switch self {
        case .hirsutism: return Color(red: 0.49, green: 0.43, blue: 0.63)
        case .acne: return Color(red: 0.91, green: 0.43, blue: 0.32)
        case .weightChange: return Color(red: 0.93, green: 0.65, blue: 0.20)
        case .moodSwings: return Color(red: 0.27, green: 0.48, blue: 0.62)
        case .hairLoss: return Color(red: 0.58, green: 0.42, blue: 0.35)
        case .darkSkinPatches: return Color(red: 0.45, green: 0.45, blue: 0.50)
        case .fatigue: return Color(red: 0.40, green: 0.45, blue: 0.55)
        case .bloating: return Color(red: 0.65, green: 0.50, blue: 0.70)
        case .pelvicPain: return Color(red: 0.80, green: 0.35, blue: 0.35)
        case .sleepChanges: return Color(red: 0.30, green: 0.40, blue: 0.60)
        case .cravings: return Color(red: 0.85, green: 0.60, blue: 0.25)
        case .breastTenderness: return Color(red: 0.75, green: 0.45, blue: 0.55)
        case .anxiety: return Color(red: 0.50, green: 0.55, blue: 0.45)
        case .headaches: return Color(red: 0.55, green: 0.40, blue: 0.50)
        }
    }
}

enum LHTestResultType: String, CaseIterable, Identifiable, Codable {
    case strongPositive
    case weakPositive
    case negative

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .strongPositive: return "Strong Positive"
        case .weakPositive: return "Weak Positive"
        case .negative: return "Negative"
        }
    }

    var shortDisplayName: String {
        switch self {
        case .strongPositive: return "Strong +"
        case .weakPositive: return "Weak +"
        case .negative: return "Negative"
        }
    }

    var icon: String {
        switch self {
        case .strongPositive: return "checkmark.circle.fill"
        case .weakPositive: return "circle.lefthalf.filled"
        case .negative: return "xmark.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .strongPositive: return Color(red: 0.86, green: 0.20, blue: 0.27)
        case .weakPositive: return Color(red: 0.93, green: 0.65, blue: 0.20)
        case .negative: return Color(red: 0.35, green: 0.66, blue: 0.46)
        }
    }

    var numericValue: Int {
        switch self {
        case .strongPositive: return 3
        case .weakPositive: return 2
        case .negative: return 1
        }
    }
}