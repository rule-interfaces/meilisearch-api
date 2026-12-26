public import Meilisearch_Types

extension Meilisearch.Path.Tasks {
    public struct Cancel: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Tasks {
    public var cancel: Meilisearch.Path.Tasks.Cancel { .init(contract: contract) }
}

extension Meilisearch.Path.Tasks.Cancel {
    public func create(
        uids: [Int64]? = nil,
        batchUids: [Int64]? = nil,
        canceledBy: [Int64]? = nil,
        types: [MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Types]? = nil,
        statuses: [MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Statuses]? = nil,
        indexUids: [String]? = nil,
        afterEnqueuedAt: String? = nil,
        beforeEnqueuedAt: String? = nil,
        afterStartedAt: String? = nil,
        beforeStartedAt: String? = nil,
        afterFinishedAt: String? = nil,
        beforeFinishedAt: String? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.tasks.cancel.create(
            MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery(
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
