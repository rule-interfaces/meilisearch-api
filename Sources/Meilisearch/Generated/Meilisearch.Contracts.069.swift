public import HTTP
public import HTTP_Router_Interface
public import Meilisearch_Types

extension Meilisearch.Path.Batches {
    public struct Stream: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Batches {
    public var stream: Meilisearch.Path.Batches.Stream { .init(contract: contract) }
}

extension Meilisearch.Path.Batches.Stream {
    public func get(
        batchUids: [Int64]? = nil,
        uids: [Int64]? = nil,
        canceledBy: [Int64]? = nil,
        types: [String]? = nil,
        statuses: [MeilisearchContracts.API.Batches.Stream.Request.GetQuery.Statuses]? = nil,
        indexUids: [String]? = nil,
        afterEnqueuedAt: String? = nil,
        beforeEnqueuedAt: String? = nil,
        afterStartedAt: String? = nil,
        beforeStartedAt: String? = nil,
        afterFinishedAt: String? = nil,
        beforeFinishedAt: String? = nil
    ) async throws(Meilisearch.Failure) -> HTTP.Stream<Meilisearch.BatchView, Meilisearch.Failure> {
        try await self.contract.batches.stream.get(
            MeilisearchContracts.API.Batches.Stream.Request.GetQuery(
                batchUids: batchUids,
                uids: uids,
                canceledBy: canceledBy,
                types: types,
                statuses: statuses,
                indexUids: indexUids,
                afterEnqueuedAt: afterEnqueuedAt,
                beforeEnqueuedAt: beforeEnqueuedAt,
                afterStartedAt: afterStartedAt,
                beforeStartedAt: beforeStartedAt,
                afterFinishedAt: afterFinishedAt,
                beforeFinishedAt: beforeFinishedAt
            )
        )
    }
}
