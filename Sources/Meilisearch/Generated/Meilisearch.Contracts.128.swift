public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct SeparatorTokens: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var separatorTokens: Meilisearch.Path.Index.Settings.SeparatorTokens { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.SeparatorTokens {
    public func list() async throws(Meilisearch.Failure) -> [String] { try await self.contract.indexes.settings.separatorTokens.list(indexUid: self.indexUid) }

    public func replace(_ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.separatorTokens.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.separatorTokens.delete(indexUid: self.indexUid) }
}
