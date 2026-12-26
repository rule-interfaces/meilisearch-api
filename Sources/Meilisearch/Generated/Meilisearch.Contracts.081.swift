public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Mcp: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var mcp: Meilisearch.Path.Mcp { .init(contract: contract) }
}

extension Meilisearch.Path.Mcp {
    public func create(jsonrpc: String, id: Meilisearch.RequestId, method: String, params: Meilisearch.ParamsWithMeta) async throws(Meilisearch.Failure) -> Meilisearch.McpResponse {
        try await self.contract.mcp.create(MeilisearchContracts.API.Mcp.Request.Create(jsonrpc: jsonrpc, id: id, method: method, params: params))
    }
}
