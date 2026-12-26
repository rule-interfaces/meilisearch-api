public import Meilisearch_Types

extension Meilisearch.Path.Rule {
    public struct Target: Sendable {
        package let contract: MeilisearchContracts.API
        package let uid: String
    }
}

extension Meilisearch.Path.Rule {
    public var target: Meilisearch.Path.Rule.Target { .init(contract: contract, uid: uid) }
}

extension Meilisearch.Path.Rule.Target {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.DynamicSearchRuleTarget { try await self.contract.dynamicSearchRules.target.get(uid: self.uid) }
}
