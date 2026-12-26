public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var data: Meilisearch.McpErrorData?

        public init(code: Int64, message: String, data: Meilisearch.McpErrorData? = nil) {
            self.code = code
            self.message = message
            self.data = data
        }
    }
}
