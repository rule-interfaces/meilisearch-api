public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct ProximityPrecision: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var proximityPrecision: Meilisearch.Path.Index.Settings.ProximityPrecision { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.ProximityPrecision {
    public func get() async throws(Meilisearch.Failure) -> MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Reply.Get {
        try await self.contract.indexes.settings.proximityPrecision.get(indexUid: self.indexUid)
    }

    public func replace(_ request: MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request.ReplaceBody) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.proximityPrecision.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.proximityPrecision.delete(indexUid: self.indexUid) }
}
