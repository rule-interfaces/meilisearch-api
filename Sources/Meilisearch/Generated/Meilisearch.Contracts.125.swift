public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct RankingRules: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var rankingRules: Meilisearch.Path.Index.Settings.RankingRules { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.RankingRules {
    public func list() async throws(Meilisearch.Failure) -> [Meilisearch.RankingRuleView] { try await self.contract.indexes.settings.rankingRules.list(indexUid: self.indexUid) }

    public func replace(_ request: [Meilisearch.RankingRuleView]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.rankingRules.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.rankingRules.delete(indexUid: self.indexUid) }
}
