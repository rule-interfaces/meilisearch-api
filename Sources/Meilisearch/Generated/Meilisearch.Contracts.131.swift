public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct Synonyms: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var synonyms: Meilisearch.Path.Index.Settings.Synonyms { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.Synonyms {
    public func get() async throws(Meilisearch.Failure) -> [String: [String]] { try await self.contract.indexes.settings.synonyms.get(indexUid: self.indexUid) }

    public func replace(_ request: [String: [String]]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.synonyms.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.synonyms.delete(indexUid: self.indexUid) }
}
