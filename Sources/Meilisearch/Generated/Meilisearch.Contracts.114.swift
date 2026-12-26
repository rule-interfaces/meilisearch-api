public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct DistinctAttribute: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var distinctAttribute: Meilisearch.Path.Index.Settings.DistinctAttribute { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.DistinctAttribute {
    public func get() async throws(Meilisearch.Failure) -> String? { try await self.contract.indexes.settings.distinctAttribute.get(indexUid: self.indexUid) }

    public func replace(_ request: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.distinctAttribute.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.distinctAttribute.delete(indexUid: self.indexUid) }
}
