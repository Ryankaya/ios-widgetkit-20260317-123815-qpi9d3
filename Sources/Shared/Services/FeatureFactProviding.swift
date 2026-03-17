import Foundation

protocol FeatureFactProviding {
    func allFacts() -> [FeatureFact]
    func randomFact() -> FeatureFact
}

struct WidgetKitFactProvider: FeatureFactProviding {
    private let facts: [FeatureFact] = [
        FeatureFact(
            title: "Timeline Driven",
            detail: "Widget timelines precompute entries so iOS can render your widget efficiently."
        ),
        FeatureFact(
            title: "Multiple Families",
            detail: "One widget target can support systemSmall, systemMedium, and systemLarge with tailored layouts."
        ),
        FeatureFact(
            title: "Snapshot First",
            detail: "WidgetKit requests a quick snapshot before full timelines, keeping gallery previews responsive."
        ),
        FeatureFact(
            title: "Privacy Aware",
            detail: "Widgets can supply placeholder data to avoid showing sensitive content on the lock screen."
        )
    ]

    func allFacts() -> [FeatureFact] {
        facts
    }

    func randomFact() -> FeatureFact {
        facts.randomElement() ?? FeatureFact(title: "WidgetKit", detail: "Build glanceable, timely UI surfaces.")
    }
}
