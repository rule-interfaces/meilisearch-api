public import Meilisearch_Types

extension Meilisearch.Path {
    public struct DynamicSearchRules: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var dynamicSearchRules: Meilisearch.Path.DynamicSearchRules { .init(contract: contract) }
}

extension Meilisearch.Path.DynamicSearchRules {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        filter: Meilisearch.ListRulesFilter? = nil,
        showTarget: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.DynamicSearchRules {
        try await self.contract.dynamicSearchRules.list(MeilisearchContracts.API.DynamicSearchRules.Request.List(offset: offset, limit: limit, filter: filter, showTarget: showTarget))
    }

    public func clear() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.dynamicSearchRules.clear() }
}
