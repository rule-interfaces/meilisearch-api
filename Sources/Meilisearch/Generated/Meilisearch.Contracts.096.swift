public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Batch: Sendable {
        package let contract: MeilisearchContracts.API
        package let batchId: String
    }
}

extension Meilisearch.Path {
    public func batch(_ batchId: String) -> Meilisearch.Path.Batch { .init(contract: contract, batchId: batchId) }
}

extension Meilisearch.Path.Batch {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.BatchView { try await self.contract.batches.get(batchId: self.batchId) }
}
