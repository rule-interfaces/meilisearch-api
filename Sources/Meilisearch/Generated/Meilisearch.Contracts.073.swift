public import Meilisearch_Types

extension Meilisearch.Path {
    public struct ExperimentalFeatures: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var experimentalFeatures: Meilisearch.Path.ExperimentalFeatures { .init(contract: contract) }
}

extension Meilisearch.Path.ExperimentalFeatures {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.RuntimeTogglableFeatures { try await self.contract.experimentalFeatures.get() }

    public func update(
        metrics: Bool? = nil,
        logsRoute: Bool? = nil,
        tasksStreamingRoute: Bool? = nil,
        editDocumentsByFunction: Bool? = nil,
        containsFilter: Bool? = nil,
        dynamicSearchRules: Bool? = nil,
        network: Bool? = nil,
        getTaskDocumentsRoute: Bool? = nil,
        taskQueueCompactionRoute: Bool? = nil,
        compositeEmbedders: Bool? = nil,
        chatCompletions: Bool? = nil,
        multimodal: Bool? = nil,
        foreignKeys: Bool? = nil,
        legacySearch: Bool? = nil,
        mcpRoute: Bool? = nil,
        ignoreEmbedderFailure: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.RuntimeTogglableFeatures {
        try await self.contract.experimentalFeatures.update(
            MeilisearchContracts.API.ExperimentalFeatures.Request.Update(
                metrics: metrics,
                logsRoute: logsRoute,
                tasksStreamingRoute: tasksStreamingRoute,
                editDocumentsByFunction: editDocumentsByFunction,
                containsFilter: containsFilter,
                dynamicSearchRules: dynamicSearchRules,
                network: network,
                getTaskDocumentsRoute: getTaskDocumentsRoute,
                taskQueueCompactionRoute: taskQueueCompactionRoute,
                compositeEmbedders: compositeEmbedders,
                chatCompletions: chatCompletions,
                multimodal: multimodal,
                foreignKeys: foreignKeys,
                legacySearch: legacySearch,
                mcpRoute: mcpRoute,
                ignoreEmbedderFailure: ignoreEmbedderFailure
            )
        )
    }
}
