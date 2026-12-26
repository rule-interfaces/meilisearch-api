public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct SortableAttributes: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var sortableAttributes: Meilisearch.Path.Index.Settings.SortableAttributes { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.SortableAttributes {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.sortableAttributes.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.sortableAttributes.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.sortableAttributes.delete(indexUid: self.indexUid) }
}
