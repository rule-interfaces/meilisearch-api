public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpResponse: Hashable, Sendable, JSON.Coded {
        public var jsonrpc: String
        public var id: Meilisearch.RequestId
        public var result: Meilisearch.McpResult?
        public var error: Meilisearch.McpError?

        public init(jsonrpc: String, id: Meilisearch.RequestId, result: Meilisearch.McpResult? = nil, error: Meilisearch.McpError? = nil) {
            self.jsonrpc = jsonrpc
            self.id = id
            self.result = result
            self.error = error
        }
    }
}
