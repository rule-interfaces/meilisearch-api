public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct DisplayedAttributes: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var displayedAttributes: Meilisearch.Path.Index.Settings.DisplayedAttributes { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.DisplayedAttributes {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.displayedAttributes.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.displayedAttributes.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.displayedAttributes.delete(indexUid: self.indexUid) }
}
