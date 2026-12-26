public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct NonSeparatorTokens: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var nonSeparatorTokens: Meilisearch.Path.Index.Settings.NonSeparatorTokens { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.NonSeparatorTokens {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.nonSeparatorTokens.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.nonSeparatorTokens.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.nonSeparatorTokens.delete(indexUid: self.indexUid) }
}
