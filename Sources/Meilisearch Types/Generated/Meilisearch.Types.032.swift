import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSettings: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("documentTemplate")
        public var documentTemplate: String?
        @Named("documentTemplateMaxBytes")
        public var documentTemplateMaxBytes: Int64?
        @Named("searchParameters")
        public var searchParameters: Meilisearch.ChatSearchParams?

        public init(description: String? = nil, documentTemplate: String? = nil, documentTemplateMaxBytes: Int64? = nil, searchParameters: Meilisearch.ChatSearchParams? = nil) {
            self.description = description
            self.documentTemplate = documentTemplate
            self.documentTemplateMaxBytes = documentTemplateMaxBytes
            self.searchParameters = searchParameters
        }
    }
}
