public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Snapshots: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var snapshots: Meilisearch.Path.Snapshots { .init(contract: contract) }
}

extension Meilisearch.Path.Snapshots {
    public func create() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.snapshots.create() }
}
