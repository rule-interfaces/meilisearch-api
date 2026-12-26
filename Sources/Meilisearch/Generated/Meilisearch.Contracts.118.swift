public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct FilterableAttributes: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var filterableAttributes: Meilisearch.Path.Index.Settings.FilterableAttributes { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.FilterableAttributes {
    public func list() async throws(Meilisearch.Failure) -> [Meilisearch.FilterableAttributesRule] { try await self.contract.indexes.settings.filterableAttributes.list(indexUid: self.indexUid) }

    public func replace(_ request: [Meilisearch.FilterableAttributesRule]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.filterableAttributes.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.filterableAttributes.delete(indexUid: self.indexUid) }
}
