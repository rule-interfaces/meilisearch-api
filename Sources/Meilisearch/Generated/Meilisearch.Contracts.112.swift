public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct Dictionary: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var dictionary: Meilisearch.Path.Index.Settings.Dictionary { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.Dictionary {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.dictionary.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.dictionary.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.dictionary.delete(indexUid: self.indexUid) }
}
