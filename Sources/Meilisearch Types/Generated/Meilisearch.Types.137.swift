public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpCapabilities: Hashable, Sendable, JSON.Coded {
        public var tools: [String: JSON]?

        public init(tools: [String: JSON]? = nil) {
            self.tools = tools
        }
    }
}
