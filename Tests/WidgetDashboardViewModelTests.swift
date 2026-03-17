import XCTest
@testable import WidgetPulseApp

@MainActor
final class WidgetDashboardViewModelTests: XCTestCase {
    func testLoadFactsSetsInitialFeature() {
        let provider = MockFeatureFactProvider()
        let viewModel = WidgetDashboardViewModel(factProvider: provider)

        XCTAssertEqual(viewModel.allFacts.count, 2)
        XCTAssertEqual(viewModel.featuredFact?.title, "First")
    }

    func testPickRandomFactUsesProvider() {
        let provider = MockFeatureFactProvider()
        let viewModel = WidgetDashboardViewModel(factProvider: provider)

        viewModel.pickRandomFact()

        XCTAssertEqual(viewModel.featuredFact?.title, "Second")
    }
}

private struct MockFeatureFactProvider: FeatureFactProviding {
    private let first = FeatureFact(title: "First", detail: "One")
    private let second = FeatureFact(title: "Second", detail: "Two")

    func allFacts() -> [FeatureFact] {
        [first, second]
    }

    func randomFact() -> FeatureFact {
        second
    }
}
