public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Tasks: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var tasks: Meilisearch.Path.Tasks { .init(contract: contract) }
}

extension Meilisearch.Path.Tasks {
    public func list(
        limit: Int64? = nil,
        from: Int64? = nil,
        reverse: Bool? = nil,
        batchUids: [Int64]? = nil,
        uids: [Int64]? = nil,
        canceledBy: [Int64]? = nil,
        types: [String]? = nil,
        statuses: [MeilisearchContracts.API.Tasks.Request.ListQuery.Statuses]? = nil,
        indexUids: [String]? = nil,
        afterEnqueuedAt: String? = nil,
        beforeEnqueuedAt: String? = nil,
        afterStartedAt: String? = nil,
        beforeStartedAt: String? = nil,
        afterFinishedAt: String? = nil,
        beforeFinishedAt: String? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.AllTasks {
        try await self.contract.tasks.list(
            MeilisearchContracts.API.Tasks.Request.ListQuery(
                limit: limit,
                from: from,
                reverse: reverse,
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

    public func delete(
        uids: [Int64]? = nil,
        batchUids: [Int64]? = nil,
        canceledBy: [Int64]? = nil,
        types: [MeilisearchContracts.API.Tasks.Request.DeleteQuery.Types]? = nil,
        statuses: [MeilisearchContracts.API.Tasks.Request.DeleteQuery.Statuses]? = nil,
        indexUids: [String]? = nil,
        afterEnqueuedAt: String? = nil,
        beforeEnqueuedAt: String? = nil,
        afterStartedAt: String? = nil,
        beforeStartedAt: String? = nil,
        afterFinishedAt: String? = nil,
        beforeFinishedAt: String? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.tasks.delete(
            MeilisearchContracts.API.Tasks.Request.DeleteQuery(
                uids: uids,
                batchUids: batchUids,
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
