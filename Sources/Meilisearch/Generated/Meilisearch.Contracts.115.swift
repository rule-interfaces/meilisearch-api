public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct Embedders: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var embedders: Meilisearch.Path.Index.Settings.Embedders { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.Embedders {
    public func get() async throws(Meilisearch.Failure) -> [String: MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get?] {
        try await self.contract.indexes.settings.embedders.get(indexUid: self.indexUid)
    }

    public func update(_ request: [String: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody?]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.embedders.update(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.embedders.delete(indexUid: self.indexUid) }
}
