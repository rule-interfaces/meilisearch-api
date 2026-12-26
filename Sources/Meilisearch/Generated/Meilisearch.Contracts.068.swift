public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Batches: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var batches: Meilisearch.Path.Batches { .init(contract: contract) }
}

extension Meilisearch.Path.Batches {
    public func list(
        limit: Int64? = nil,
        from: Int64? = nil,
        reverse: Bool? = nil,
        batchUids: [Int64]? = nil,
        uids: [Int64]? = nil,
        canceledBy: [Int64]? = nil,
        types: [String]? = nil,
        statuses: [MeilisearchContracts.API.Batches.Request.ListQuery.Statuses]? = nil,
        indexUids: [String]? = nil,
        afterEnqueuedAt: String? = nil,
        beforeEnqueuedAt: String? = nil,
        afterStartedAt: String? = nil,
        beforeStartedAt: String? = nil,
        afterFinishedAt: String? = nil,
        beforeFinishedAt: String? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.AllBatches {
        try await self.contract.batches.list(
            MeilisearchContracts.API.Batches.Request.ListQuery(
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
}
