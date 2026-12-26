public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct StopWords: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var stopWords: Meilisearch.Path.Index.Settings.StopWords { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.StopWords {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.stopWords.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.stopWords.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.stopWords.delete(indexUid: self.indexUid) }
}
