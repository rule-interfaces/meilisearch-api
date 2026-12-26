public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct WordPosition: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var wordPosition: Meilisearch.Path.Index.Settings.WordPosition { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.WordPosition {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.WordPositionSettings { try await self.contract.indexes.settings.wordPosition.get(indexUid: self.indexUid) }

    public func update(enabled: Bool? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.wordPosition.update(indexUid: self.indexUid, MeilisearchContracts.API.Indexes.Settings.WordPosition.Request.Update(enabled: enabled))
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.wordPosition.delete(indexUid: self.indexUid) }
}
