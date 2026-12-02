import Foundation
import SwiftUI

public enum WidgetType: String, CaseIterable, Identifiable, Codable {
    case clock
    case date
    case quote
    case photo
    case countdown
    case stepper
    case steps
    case battery
    case habits
    case calendar

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .clock: return "Часы"
        case .date: return "Дата"
        case .quote: return "Цитата"
        case .photo: return "Фото"
        case .countdown: return "Countdown"
        case .stepper: return "Счётчик"
        case .steps: return "Шаги"
        case .battery: return "Батарея"
        case .habits: return "Привычки"
        case .calendar: return "Календарь"
        }
    }

    public var icon: String {
        switch self {
        case .clock: return "clock.fill"
        case .date: return "calendar"
        case .quote: return "quote.bubble.fill"
        case .photo: return "photo.fill"
        case .countdown: return "timer"
        case .stepper: return "plusminus.circle.fill"
        case .steps: return "figure.walk"
        case .battery: return "battery.100"
        case .habits: return "checkmark.circle.fill"
        case .calendar: return "calendar.badge.clock"
        }
    }

    public var color: Color {
        switch self {
        case .clock: return .blue
        case .date: return .purple
        case .quote: return .orange
        case .photo: return .pink
        case .countdown: return .red
        case .stepper: return .green
        case .steps: return .cyan
        case .battery: return .yellow
        case .habits: return .mint
        case .calendar: return .indigo
        }
    }

    public var isPro: Bool {
        switch self {
        case .clock, .date, .quote, .stepper, .battery:
            return false
        case .photo, .countdown, .steps, .habits, .calendar:
            return true
        }
    }
}
