import Foundation

/// Shared storage между app и widget extension через App Groups
public final class SharedStorage {
    public static let shared = SharedStorage()

    private let suiteName = "group.com.lazarevpavel.WidgetCraft"
    private lazy var userDefaults = UserDefaults(suiteName: suiteName)

    private init() {}

    // MARK: - Keys

    private enum Keys {
        static let steppers = "steppers"
        static let stepsGoal = "stepsGoal"
        static let selectedQuoteCategory = "selectedQuoteCategory"
    }

    // MARK: - Steppers

    public func saveSteppers(_ steppers: [StepperConfig]) {
        guard let data = try? JSONEncoder().encode(steppers) else { return }
        userDefaults?.set(data, forKey: Keys.steppers)
    }

    public func loadSteppers() -> [StepperConfig] {
        guard let data = userDefaults?.data(forKey: Keys.steppers),
              let steppers = try? JSONDecoder().decode([StepperConfig].self, from: data) else {
            return [.default]
        }
        return steppers
    }

    public func updateStepper(_ stepper: StepperConfig) {
        var steppers = loadSteppers()
        if let index = steppers.firstIndex(where: { $0.id == stepper.id }) {
            steppers[index] = stepper
        } else {
            steppers.append(stepper)
        }
        saveSteppers(steppers)
    }

    public func getStepper(by id: UUID) -> StepperConfig? {
        loadSteppers().first { $0.id == id }
    }

    // MARK: - Steps Goal

    public var stepsGoal: Int {
        get { userDefaults?.integer(forKey: Keys.stepsGoal) ?? 10_000 }
        set { userDefaults?.set(newValue, forKey: Keys.stepsGoal) }
    }

    // MARK: - Quote Category

    public var selectedQuoteCategory: QuoteCategory? {
        get {
            guard let raw = userDefaults?.string(forKey: Keys.selectedQuoteCategory) else { return nil }
            return QuoteCategory(rawValue: raw)
        }
        set {
            userDefaults?.set(newValue?.rawValue, forKey: Keys.selectedQuoteCategory)
        }
    }
}
