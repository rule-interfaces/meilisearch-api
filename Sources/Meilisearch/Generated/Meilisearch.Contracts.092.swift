public import Meilisearch_Types

extension Meilisearch.Path.Tasks {
    public struct Compact: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Tasks {
    public var compact: Meilisearch.Path.Tasks.Compact { .init(contract: contract) }
}

extension Meilisearch.Path.Tasks.Compact {
    public func create() async throws(Meilisearch.Failure) -> Meilisearch.TaskCompactionSummary { try await self.contract.tasks.compact.create() }
}
