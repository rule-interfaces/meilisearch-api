public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Metrics: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var metrics: Meilisearch.Path.Metrics { .init(contract: contract) }
}

extension Meilisearch.Path.Metrics {
    public func get() async throws(Meilisearch.Failure) -> String { try await self.contract.metrics.get() }
}
