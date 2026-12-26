public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Health: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var health: Meilisearch.Path.Health { .init(contract: contract) }
}

extension Meilisearch.Path.Health {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.HealthResponse { try await self.contract.health.get() }
}
