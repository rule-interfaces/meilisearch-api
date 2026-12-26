import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerMeta: Hashable, Sendable, JSON.Coded {
        @Named("io.modelcontextprotocol/serverInfo")
        public var ioModelcontextprotocolServerInfo: Meilisearch.ClientServerInfo

        public init(ioModelcontextprotocolServerInfo: Meilisearch.ClientServerInfo) {
            self.ioModelcontextprotocolServerInfo = ioModelcontextprotocolServerInfo
        }
    }
}
