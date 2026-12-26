import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpResult: Hashable, Sendable, JSON.Coded {
        @Named("resultType")
        public var resultType: String
        @Named("ttlMs")
        public var ttlMs: Int64
        @Named("cacheScope")
        public var cacheScope: String
        @Named("isError")
        public var isError: Bool?
        @Named("supportedVersions")
        public var supportedVersions: [String]?
        public var tools: [Meilisearch.McpToolDefinition]?
        public var resources: [JSON]?
        public var prompts: [JSON]?
        @Named("_meta")
        public var meta: Meilisearch.McpServerMeta?
        public var capabilities: Meilisearch.McpCapabilities?
        public var content: [Meilisearch.McpTextContentOutput]?
        @Named("structuredContent")
        public var structuredContent: JSON?
        public var instructions: String?

        public init(
            resultType: String,
            ttlMs: Int64,
            cacheScope: String,
            isError: Bool? = nil,
            supportedVersions: [String]? = nil,
            tools: [Meilisearch.McpToolDefinition]? = nil,
            resources: [JSON]? = nil,
            prompts: [JSON]? = nil,
            meta: Meilisearch.McpServerMeta? = nil,
            capabilities: Meilisearch.McpCapabilities? = nil,
            content: [Meilisearch.McpTextContentOutput]? = nil,
            structuredContent: JSON? = nil,
            instructions: String? = nil
        ) {
            self.resultType = resultType
            self.ttlMs = ttlMs
            self.cacheScope = cacheScope
            self.isError = isError
            self.supportedVersions = supportedVersions
            self.tools = tools
            self.resources = resources
            self.prompts = prompts
            self.meta = meta
            self.capabilities = capabilities
            self.content = content
            self.structuredContent = structuredContent
            self.instructions = instructions
        }
    }
}
