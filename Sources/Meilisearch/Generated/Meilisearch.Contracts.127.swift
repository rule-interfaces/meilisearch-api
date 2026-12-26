public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct SearchableAttributes: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var searchableAttributes: Meilisearch.Path.Index.Settings.SearchableAttributes { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.SearchableAttributes {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.searchableAttributes.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.searchableAttributes.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.searchableAttributes.delete(indexUid: self.indexUid) }
}
