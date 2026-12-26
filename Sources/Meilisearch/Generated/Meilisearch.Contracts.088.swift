public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Stats: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var stats: Meilisearch.Path.Stats { .init(contract: contract) }
}

extension Meilisearch.Path.Stats {
    public func get(showInternalDatabaseSizes: Bool? = nil, sizeFormat: MeilisearchContracts.API.Stats.Request.GetQuery.SizeFormat? = nil) async throws(Meilisearch.Failure) -> Meilisearch.Stats {
        try await self.contract.stats.get(MeilisearchContracts.API.Stats.Request.GetQuery(showInternalDatabaseSizes: showInternalDatabaseSizes, sizeFormat: sizeFormat))
    }
}
