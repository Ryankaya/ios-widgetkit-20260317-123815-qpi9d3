import SwiftUI
import WidgetKit

struct WidgetPulseEntry: TimelineEntry {
    let date: Date
    let fact: FeatureFact
}

struct WidgetPulseTimelineProvider: TimelineProvider {
    private let factProvider: FeatureFactProviding = WidgetKitFactProvider()

    func placeholder(in context: Context) -> WidgetPulseEntry {
        WidgetPulseEntry(
            date: Date(),
            fact: FeatureFact(title: "Timeline Driven", detail: "Widget timelines are precomputed.")
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (WidgetPulseEntry) -> Void) {
        completion(WidgetPulseEntry(date: Date(), fact: factProvider.randomFact()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WidgetPulseEntry>) -> Void) {
        var entries: [WidgetPulseEntry] = []
        let now = Date()

        for offset in 0..<6 {
            if let date = Calendar.current.date(byAdding: .minute, value: offset * 30, to: now) {
                let entry = WidgetPulseEntry(date: date, fact: factProvider.randomFact())
                entries.append(entry)
            }
        }

        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

struct WidgetPulseWidgetView: View {
    let entry: WidgetPulseTimelineProvider.Entry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("WidgetPulse")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            Text(entry.fact.title)
                .font(.headline)
                .lineLimit(2)

            Text(entry.fact.detail)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(3)

            Spacer(minLength: 0)

            Text(entry.date, style: .time)
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

struct WidgetPulseWidget: Widget {
    let kind: String = "WidgetPulseWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WidgetPulseTimelineProvider()) { entry in
            WidgetPulseWidgetView(entry: entry)
        }
        .configurationDisplayName("WidgetPulse Facts")
        .description("Shows rotating WidgetKit concepts on a timeline.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

@main
struct WidgetPulseWidgetBundle: WidgetBundle {
    var body: some Widget {
        WidgetPulseWidget()
    }
}

