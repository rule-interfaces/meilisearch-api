public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Export: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var export: Meilisearch.Path.Export { .init(contract: contract) }
}

extension Meilisearch.Path.Export {
    public func create(
        url: String,
        apiKey: String? = nil,
        payloadSize: String? = nil,
        indexes: [String: Meilisearch.ExportIndexSettings]? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.export.create(MeilisearchContracts.API.Export.Request.Create(url: url, apiKey: apiKey, payloadSize: payloadSize, indexes: indexes))
    }
}
