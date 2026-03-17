import SwiftUI

struct WidgetDashboardView: View {
    @StateObject private var viewModel = WidgetDashboardViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    headerCard
                    featuredCard
                    factsSection
                }
                .padding(20)
            }
            .navigationTitle("WidgetPulse")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Randomize") {
                        viewModel.pickRandomFact()
                    }
                    .accessibilityIdentifier("randomizeFactButton")
                }
            }
        }
    }

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("WidgetKit Demo")
                .font(.title2.weight(.bold))
            Text("Add the WidgetPulse widget from the Home Screen widget gallery to see the timeline-backed card. This app mirrors the same data model used by the extension.")
                .font(.body)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 16))
    }

    private var featuredCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Featured Fact")
                .font(.headline)

            if let fact = viewModel.featuredFact {
                Text(fact.title)
                    .font(.title3.weight(.semibold))
                Text(fact.detail)
                    .font(.body)
                    .foregroundStyle(.secondary)
            } else {
                Text("No fact available.")
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var factsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Core WidgetKit Concepts")
                .font(.headline)

            ForEach(viewModel.allFacts) { fact in
                VStack(alignment: .leading, spacing: 4) {
                    Text(fact.title)
                        .font(.subheadline.weight(.semibold))
                    Text(fact.detail)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}

