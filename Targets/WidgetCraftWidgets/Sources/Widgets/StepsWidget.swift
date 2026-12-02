import SwiftUI
import WidgetKit
import WidgetCraftKit

struct StepsWidget: Widget {
    let kind: String = "StepsWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: StepsTimelineProvider()) { entry in
            StepsWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Шаги")
        .description("Отслеживайте свои шаги из Apple Health")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Timeline Provider

struct StepsTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> StepsEntry {
        StepsEntry(date: Date(), data: .placeholder)
    }

    func getSnapshot(in context: Context, completion: @escaping (StepsEntry) -> Void) {
        Task {
            let goal = SharedStorage.shared.stepsGoal
            let data = await HealthKitService.shared.fetchStepsData(goal: goal)
            completion(StepsEntry(date: Date(), data: data))
        }
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StepsEntry>) -> Void) {
        Task {
            let goal = SharedStorage.shared.stepsGoal
            let data = await HealthKitService.shared.fetchStepsData(goal: goal)
            let entry = StepsEntry(date: Date(), data: data)

            // Update every 15 minutes
            let nextUpdate = Calendar.current.date(byAdding: .minute, value: 15, to: Date())!
            let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
            completion(timeline)
        }
    }
}

// MARK: - Entry

struct StepsEntry: TimelineEntry {
    let date: Date
    let data: StepsData
}

// MARK: - View

struct StepsWidgetView: View {
    let entry: StepsEntry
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
            Image(systemName: "figure.walk")
                .font(.title2)
                .foregroundStyle(.cyan)

            Text(entry.data.formattedSteps)
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .monospacedDigit()

            // Progress bar
            ProgressView(value: entry.data.progress)
                .tint(.cyan)
                .scaleEffect(x: 1, y: 1.5, anchor: .center)
                .padding(.horizontal, 8)

            Text("goal: \(entry.data.formattedGoal)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }

    private var mediumView: some View {
        HStack(spacing: 20) {
            // Circular progress
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 10)

                Circle()
                    .trim(from: 0, to: entry.data.progress)
                    .stroke(Color.cyan, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .rotationEffect(.degrees(-90))

                VStack(spacing: 2) {
                    Text("\(entry.data.percentage)%")
                        .font(.title2.bold())

                    Image(systemName: "figure.walk")
                        .font(.caption)
                        .foregroundStyle(.cyan)
                }
            }
            .frame(width: 80, height: 80)

            VStack(alignment: .leading, spacing: 8) {
                Text("Шаги")
                    .font(.headline)
                    .foregroundStyle(.secondary)

                Text(entry.data.formattedSteps)
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .monospacedDigit()

                Text("из \(entry.data.goal.formatted())")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }

            Spacer()
        }
        .padding(.leading, 8)
    }
}

#Preview(as: .systemSmall) {
    StepsWidget()
} timeline: {
    StepsEntry(date: Date(), data: .placeholder)
}
