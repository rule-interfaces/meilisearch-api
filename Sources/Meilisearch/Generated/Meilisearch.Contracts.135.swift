public import Meilisearch_Types

extension Meilisearch.Path.Index {
    public struct Stats: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index {
    public var stats: Meilisearch.Path.Index.Stats { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Stats {
    public func get(
        showInternalDatabaseSizes: Bool? = nil,
        sizeFormat: MeilisearchContracts.API.Indexes.Stats.Request.GetQuery.SizeFormat? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.IndexStats {
        try await self.contract.indexes.stats.get(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Stats.Request.GetQuery(showInternalDatabaseSizes: showInternalDatabaseSizes, sizeFormat: sizeFormat)
        )
    }
}
