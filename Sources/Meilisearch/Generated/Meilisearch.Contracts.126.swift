public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct SearchCutoffMs: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var searchCutoffMs: Meilisearch.Path.Index.Settings.SearchCutoffMs { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.SearchCutoffMs {
    public func get() async throws(Meilisearch.Failure) -> Int64? { try await self.contract.indexes.settings.searchCutoffMs.get(indexUid: self.indexUid) }

    public func replace(_ request: Int64) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.searchCutoffMs.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.searchCutoffMs.delete(indexUid: self.indexUid) }
}
