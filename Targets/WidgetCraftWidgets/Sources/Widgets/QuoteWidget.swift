import SwiftUI
import WidgetKit
import WidgetCraftKit

struct QuoteWidget: Widget {
    let kind: String = "QuoteWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QuoteTimelineProvider()) { entry in
            QuoteWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Цитата")
        .description("Вдохновляющие цитаты каждый день")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Timeline Provider

struct QuoteTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> QuoteEntry {
        QuoteEntry(date: Date(), quote: Quote.defaultQuotes[0])
    }

    func getSnapshot(in context: Context, completion: @escaping (QuoteEntry) -> Void) {
        let category = SharedStorage.shared.selectedQuoteCategory
        let quote = Quote.random(category: category)
        completion(QuoteEntry(date: Date(), quote: quote))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<QuoteEntry>) -> Void) {
        let category = SharedStorage.shared.selectedQuoteCategory
        let quote = Quote.random(category: category)

        // Update once per day
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 6, to: Date())!
        let entry = QuoteEntry(date: Date(), quote: quote)
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
}

// MARK: - Entry

struct QuoteEntry: TimelineEntry {
    let date: Date
    let quote: Quote
}

// MARK: - View

struct QuoteWidgetView: View {
    let entry: QuoteEntry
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
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: "quote.opening")
                .font(.caption)
                .foregroundStyle(.orange)

            Text(entry.quote.text)
                .font(.caption)
                .lineLimit(5)
                .minimumScaleFactor(0.8)

            Spacer()

            if let author = entry.quote.author {
                Text("— \(author)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
    }

    private var mediumView: some View {
        HStack(alignment: .top) {
            Image(systemName: "quote.opening")
                .font(.title2)
                .foregroundStyle(.orange)

            VStack(alignment: .leading, spacing: 8) {
                Text(entry.quote.text)
                    .font(.callout)
                    .lineLimit(4)

                Spacer()

                if let author = entry.quote.author {
                    Text("— \(author)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()
        }
    }
}

#Preview(as: .systemMedium) {
    QuoteWidget()
} timeline: {
    QuoteEntry(date: Date(), quote: Quote.defaultQuotes[0])
}
