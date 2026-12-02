import Foundation
import SwiftUI

/// Конфигурация виджета шагов
public struct StepsConfig: Codable, Equatable, Identifiable {
    public let id: UUID
    public var goal: Int
    public var showProgress: Bool
    public var style: StepsStyle

    public init(
        id: UUID = UUID(),
        goal: Int = 10_000,
        showProgress: Bool = true,
        style: StepsStyle = .circular
    ) {
        self.id = id
        self.goal = goal
        self.showProgress = showProgress
        self.style = style
    }
}

public enum StepsStyle: String, Codable, CaseIterable {
    case circular
    case linear
    case minimal

    public var displayName: String {
        switch self {
        case .circular: return "Круговой"
        case .linear: return "Линейный"
        case .minimal: return "Минимальный"
        }
    }
}

/// Данные о шагах для виджета
public struct StepsData: Equatable {
    public let steps: Int
    public let goal: Int
    public let date: Date

    public init(steps: Int, goal: Int, date: Date = Date()) {
        self.steps = steps
        self.goal = goal
        self.date = date
    }

    public var progress: Double {
        guard goal > 0 else { return 0 }
        return min(Double(steps) / Double(goal), 1.0)
    }

    public var percentage: Int {
        Int(progress * 100)
    }

    public var formattedSteps: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSNumber(value: steps)) ?? "\(steps)"
    }

    public var formattedGoal: String {
        if goal >= 1000 {
            return "\(goal / 1000)k"
        }
        return "\(goal)"
    }

    public static let placeholder = StepsData(steps: 7432, goal: 10000)
}
