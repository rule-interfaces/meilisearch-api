import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolDefinition: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var title: String
        public var description: String
        @Named("inputSchema")
        public var inputSchema: JSON

        public init(name: String, title: String, description: String, inputSchema: JSON) {
            self.name = name
            self.title = title
            self.description = description
            self.inputSchema = inputSchema
        }
    }
}
