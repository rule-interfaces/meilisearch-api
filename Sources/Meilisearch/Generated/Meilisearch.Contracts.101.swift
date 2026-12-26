public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Rule: Sendable {
        package let contract: MeilisearchContracts.API
        package let uid: String
    }
}

extension Meilisearch.Path {
    public func rule(_ uid: String) -> Meilisearch.Path.Rule { .init(contract: contract, uid: uid) }
}

extension Meilisearch.Path.Rule {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.DynamicSearchRule { try await self.contract.dynamicSearchRules.get(uid: self.uid) }

    public func update(
        description: String? = nil,
        precedence: Int64? = nil,
        active: Bool? = nil,
        conditions: Meilisearch.Conditions? = nil,
        actions: Meilisearch.RuleActions? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.dynamicSearchRules.update(
            uid: self.uid,
            MeilisearchContracts.API.DynamicSearchRules.Request.Update(description: description, precedence: precedence, active: active, conditions: conditions, actions: actions)
        )
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.dynamicSearchRules.delete(uid: self.uid) }
}
