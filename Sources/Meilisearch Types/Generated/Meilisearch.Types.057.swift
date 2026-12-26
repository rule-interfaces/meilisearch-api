import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParamsWithMeta: Hashable, Sendable, JSON.Coded {
        @Named("_meta")
        public var meta: Meilisearch.McpClientMeta?
        public var name: String?
        public var arguments: JSON?

        public init(meta: Meilisearch.McpClientMeta? = nil, name: String? = nil, arguments: JSON? = nil) {
            self.meta = meta
            self.name = name
            self.arguments = arguments
        }
    }
}
