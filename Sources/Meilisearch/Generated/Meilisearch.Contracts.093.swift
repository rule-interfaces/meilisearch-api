public import HTTP
public import HTTP_Router_Interface
public import Meilisearch_Types

extension Meilisearch.Path.Tasks {
    public struct Stream: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Tasks {
    public var stream: Meilisearch.Path.Tasks.Stream { .init(contract: contract) }
}

extension Meilisearch.Path.Tasks.Stream {
    public func get(
        batchUids: [Int64]? = nil,
        uids: [Int64]? = nil,
        canceledBy: [Int64]? = nil,
        types: [String]? = nil,
        statuses: [MeilisearchContracts.API.Tasks.Stream.Request.GetQuery.Statuses]? = nil,
        indexUids: [String]? = nil,
        afterEnqueuedAt: String? = nil,
        beforeEnqueuedAt: String? = nil,
        afterStartedAt: String? = nil,
        beforeStartedAt: String? = nil,
        afterFinishedAt: String? = nil,
        beforeFinishedAt: String? = nil
    ) async throws(Meilisearch.Failure) -> HTTP.Stream<Meilisearch.TaskView, Meilisearch.Failure> {
        try await self.contract.tasks.stream.get(
            MeilisearchContracts.API.Tasks.Stream.Request.GetQuery(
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
