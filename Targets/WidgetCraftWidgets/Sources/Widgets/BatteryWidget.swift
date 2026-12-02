import SwiftUI
import WidgetKit
import WidgetCraftKit

struct BatteryWidget: Widget {
    let kind: String = "BatteryWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: BatteryTimelineProvider()) { entry in
            BatteryWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Батарея")
        .description("Красивый индикатор заряда")
        .supportedFamilies([.systemSmall])
    }
}

// MARK: - Timeline Provider

struct BatteryTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> BatteryEntry {
        BatteryEntry(date: Date(), level: 0.75, isCharging: false)
    }

    func getSnapshot(in context: Context, completion: @escaping (BatteryEntry) -> Void) {
        let level = getBatteryLevel()
        let isCharging = UIDevice.current.batteryState == .charging
        completion(BatteryEntry(date: Date(), level: level, isCharging: isCharging))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<BatteryEntry>) -> Void) {
        UIDevice.current.isBatteryMonitoringEnabled = true
        let level = getBatteryLevel()
        let isCharging = UIDevice.current.batteryState == .charging

        let entry = BatteryEntry(date: Date(), level: level, isCharging: isCharging)

        // Update every 30 minutes
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }

    private func getBatteryLevel() -> Double {
        UIDevice.current.isBatteryMonitoringEnabled = true
        let level = UIDevice.current.batteryLevel
        return level >= 0 ? Double(level) : 0.75 // -1 means unknown
    }
}

// MARK: - Entry

struct BatteryEntry: TimelineEntry {
    let date: Date
    let level: Double
    let isCharging: Bool

    var percentage: Int {
        Int(level * 100)
    }

    var color: Color {
        if isCharging { return .green }
        if level > 0.5 { return .green }
        if level > 0.2 { return .yellow }
        return .red
    }

    var icon: String {
        if isCharging { return "battery.100.bolt" }
        if level > 0.75 { return "battery.100" }
        if level > 0.5 { return "battery.75" }
        if level > 0.25 { return "battery.50" }
        return "battery.25"
    }
}

// MARK: - View

struct BatteryWidgetView: View {
    let entry: BatteryEntry

    var body: some View {
        VStack(spacing: 12) {
            // Circular progress
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 8)

                Circle()
                    .trim(from: 0, to: entry.level)
                    .stroke(entry.color, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut, value: entry.level)

                VStack(spacing: 2) {
                    Image(systemName: entry.icon)
                        .font(.title3)
                        .foregroundStyle(entry.color)

                    Text("\(entry.percentage)%")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .monospacedDigit()
                }
            }
            .frame(width: 90, height: 90)

            if entry.isCharging {
                Label("Charging", systemImage: "bolt.fill")
                    .font(.caption2)
                    .foregroundStyle(.green)
            }
        }
    }
}

#Preview(as: .systemSmall) {
    BatteryWidget()
} timeline: {
    BatteryEntry(date: Date(), level: 0.75, isCharging: false)
    BatteryEntry(date: Date(), level: 0.25, isCharging: true)
}
