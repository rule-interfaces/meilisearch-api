public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct LocalizedAttributes: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var localizedAttributes: Meilisearch.Path.Index.Settings.LocalizedAttributes { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.LocalizedAttributes {
    public func list() async throws(Meilisearch.Failure) -> [Meilisearch.LocalizedAttributesRuleView]? { try await self.contract.indexes.settings.localizedAttributes.list(indexUid: self.indexUid) }

    public func replace(_ request: [Meilisearch.LocalizedAttributesRuleView]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.localizedAttributes.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.localizedAttributes.delete(indexUid: self.indexUid) }
}
