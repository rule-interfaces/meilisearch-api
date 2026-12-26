import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpClientMeta: Hashable, Sendable, JSON.Coded {
        @Named("io.modelcontextprotocol/protocolVersion")
        public var ioModelcontextprotocolProtocolVersion: String
        @Named("io.modelcontextprotocol/clientInfo")
        public var ioModelcontextprotocolClientInfo: JSON
        @Named("io.modelcontextprotocol/clientCapabilities")
        public var ioModelcontextprotocolClientCapabilities: JSON?

        public init(ioModelcontextprotocolProtocolVersion: String, ioModelcontextprotocolClientInfo: JSON, ioModelcontextprotocolClientCapabilities: JSON? = nil) {
            self.ioModelcontextprotocolProtocolVersion = ioModelcontextprotocolProtocolVersion
            self.ioModelcontextprotocolClientInfo = ioModelcontextprotocolClientInfo
            self.ioModelcontextprotocolClientCapabilities = ioModelcontextprotocolClientCapabilities
        }
    }
}
