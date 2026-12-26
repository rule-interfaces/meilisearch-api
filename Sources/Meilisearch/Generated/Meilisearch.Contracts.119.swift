public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct ForeignKeys: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var foreignKeys: Meilisearch.Path.Index.Settings.ForeignKeys { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.ForeignKeys {
    public func list() async throws(Meilisearch.Failure) -> [Meilisearch.ForeignKey] { try await self.contract.indexes.settings.foreignKeys.list(indexUid: self.indexUid) }

    public func replace(_ request: [Meilisearch.ForeignKey]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.foreignKeys.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.foreignKeys.delete(indexUid: self.indexUid) }
}
