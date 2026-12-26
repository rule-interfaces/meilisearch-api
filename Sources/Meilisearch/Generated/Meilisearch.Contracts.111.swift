public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct Chat: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var chat: Meilisearch.Path.Index.Settings.Chat { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.Chat {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.ChatSettings { try await self.contract.indexes.settings.chat.get(indexUid: self.indexUid) }

    public func update(
        description: String? = nil,
        documentTemplate: String? = nil,
        documentTemplateMaxBytes: Int64? = nil,
        searchParameters: Meilisearch.ChatSearchParams? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.chat.update(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Settings.Chat.Request.Update(
                description: description,
                documentTemplate: documentTemplate,
                documentTemplateMaxBytes: documentTemplateMaxBytes,
                searchParameters: searchParameters
            )
        )
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.chat.delete(indexUid: self.indexUid) }
}
