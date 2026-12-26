public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct PrefixSearch: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var prefixSearch: Meilisearch.Path.Index.Settings.PrefixSearch { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.PrefixSearch {
    public func get() async throws(Meilisearch.Failure) -> MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Reply.Get {
        try await self.contract.indexes.settings.prefixSearch.get(indexUid: self.indexUid)
    }

    public func replace(_ request: MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request.ReplaceBody) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.prefixSearch.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.prefixSearch.delete(indexUid: self.indexUid) }
}
