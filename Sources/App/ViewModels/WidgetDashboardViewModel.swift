import Foundation

@MainActor
final class WidgetDashboardViewModel: ObservableObject {
    @Published private(set) var allFacts: [FeatureFact] = []
    @Published private(set) var featuredFact: FeatureFact?

    private let factProvider: FeatureFactProviding

    init(factProvider: FeatureFactProviding = WidgetKitFactProvider()) {
        self.factProvider = factProvider
        loadFacts()
    }

    func loadFacts() {
        let facts = factProvider.allFacts()
        allFacts = facts
        if featuredFact == nil {
            featuredFact = facts.first
        }
    }

    func pickRandomFact() {
        featuredFact = factProvider.randomFact()
    }
}
