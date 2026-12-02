import AppIntents
import SwiftUI
import WidgetKit
import WidgetCraftKit

struct StepperWidget: Widget {
    let kind: String = "StepperWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: StepperConfigIntent.self, provider: StepperTimelineProvider()) { entry in
            StepperWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Счётчик")
        .description("Интерактивный счётчик с кнопками +/-")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Intent

struct StepperConfigIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Настройки счётчика"
    static var description = IntentDescription("Выберите счётчик для отображения")

    @Parameter(title: "Название", default: "Counter")
    var name: String

    @Parameter(title: "Начальное значение", default: 0)
    var startValue: Int

    @Parameter(title: "Минимум", default: -100)
    var minValue: Int

    @Parameter(title: "Максимум", default: 100)
    var maxValue: Int
}

// MARK: - Timeline Provider

struct StepperTimelineProvider: AppIntentTimelineProvider {
    typealias Entry = StepperEntry
    typealias Intent = StepperConfigIntent

    func placeholder(in context: Context) -> StepperEntry {
        StepperEntry(date: Date(), config: .default)
    }

    func snapshot(for configuration: StepperConfigIntent, in context: Context) async -> StepperEntry {
        let config = StepperConfig(
            name: configuration.name,
            value: Int64(configuration.startValue),
            minValue: Int64(configuration.minValue),
            maxValue: Int64(configuration.maxValue)
        )
        return StepperEntry(date: Date(), config: config)
    }

    func timeline(for configuration: StepperConfigIntent, in context: Context) async -> Timeline<StepperEntry> {
        let config = StepperConfig(
            name: configuration.name,
            value: Int64(configuration.startValue),
            minValue: Int64(configuration.minValue),
            maxValue: Int64(configuration.maxValue)
        )
        let entry = StepperEntry(date: Date(), config: config)
        return Timeline(entries: [entry], policy: .never)
    }
}

// MARK: - Entry

struct StepperEntry: TimelineEntry {
    let date: Date
    var config: StepperConfig
}

// MARK: - App Intents for Buttons

struct IncrementStepperIntent: AppIntent {
    static var title: LocalizedStringResource = "Увеличить счётчик"

    @Parameter(title: "Stepper ID")
    var stepperId: String

    init() {}

    init(stepperId: UUID) {
        self.stepperId = stepperId.uuidString
    }

    func perform() async throws -> some IntentResult {
        guard let id = UUID(uuidString: stepperId),
              var config = SharedStorage.shared.getStepper(by: id) else {
            return .result()
        }
        config.increment()
        SharedStorage.shared.updateStepper(config)
        return .result()
    }
}

struct DecrementStepperIntent: AppIntent {
    static var title: LocalizedStringResource = "Уменьшить счётчик"

    @Parameter(title: "Stepper ID")
    var stepperId: String

    init() {}

    init(stepperId: UUID) {
        self.stepperId = stepperId.uuidString
    }

    func perform() async throws -> some IntentResult {
        guard let id = UUID(uuidString: stepperId),
              var config = SharedStorage.shared.getStepper(by: id) else {
            return .result()
        }
        config.decrement()
        SharedStorage.shared.updateStepper(config)
        return .result()
    }
}

// MARK: - View

struct StepperWidgetView: View {
    let entry: StepperEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .systemSmall:
            smallView
        case .systemMedium:
            mediumView
        default:
            smallView
        }
    }

    private var smallView: some View {
        VStack(spacing: 8) {
            Text(entry.config.name)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("\(entry.config.value)")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .monospacedDigit()

            HStack(spacing: 16) {
                Button(intent: DecrementStepperIntent(stepperId: entry.config.id)) {
                    Image(systemName: "minus.circle.fill")
                        .font(.title2)
                        .foregroundStyle(entry.config.canDecrement ? .blue : .gray)
                }
                .buttonStyle(.plain)
                .disabled(!entry.config.canDecrement)

                Button(intent: IncrementStepperIntent(stepperId: entry.config.id)) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundStyle(entry.config.canIncrement ? .green : .gray)
                }
                .buttonStyle(.plain)
                .disabled(!entry.config.canIncrement)
            }
        }
    }

    private var mediumView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.config.name)
                    .font(.headline)

                Text("min: \(entry.config.minValue) max: \(entry.config.maxValue)")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }

            Spacer()

            HStack(spacing: 20) {
                Button(intent: DecrementStepperIntent(stepperId: entry.config.id)) {
                    Image(systemName: "minus.circle.fill")
                        .font(.largeTitle)
                        .foregroundStyle(entry.config.canDecrement ? .blue : .gray)
                }
                .buttonStyle(.plain)
                .disabled(!entry.config.canDecrement)

                Text("\(entry.config.value)")
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .frame(minWidth: 60)

                Button(intent: IncrementStepperIntent(stepperId: entry.config.id)) {
                    Image(systemName: "plus.circle.fill")
                        .font(.largeTitle)
                        .foregroundStyle(entry.config.canIncrement ? .green : .gray)
                }
                .buttonStyle(.plain)
                .disabled(!entry.config.canIncrement)
            }
        }
        .padding(.horizontal, 8)
    }
}

#Preview(as: .systemMedium) {
    StepperWidget()
} timeline: {
    StepperEntry(date: Date(), config: .default)
}
