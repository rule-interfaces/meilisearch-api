import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderQueryTemplate: Hashable, Sendable, JSON.Coded {
        public var kind: Meilisearch.RenderQueryTemplate.Kind
        @Named("indexUid")
        public var indexUid: String?
        public var embedder: String?
        public var fragment: String?
        public var inline: JSON?
        @Named("documentTemplateMaxBytes")
        public var documentTemplateMaxBytes: Int64?

        public init(
            kind: Meilisearch.RenderQueryTemplate.Kind,
            indexUid: String? = nil,
            embedder: String? = nil,
            fragment: String? = nil,
            inline: JSON? = nil,
            documentTemplateMaxBytes: Int64? = nil
        ) {
            self.kind = kind
            self.indexUid = indexUid
            self.embedder = embedder
            self.fragment = fragment
            self.inline = inline
            self.documentTemplateMaxBytes = documentTemplateMaxBytes
        }
    }
}

extension Meilisearch.RenderQueryTemplate.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "documentTemplate": .documentTemplate
            case "chatDocumentTemplate": .chatDocumentTemplate
            case "indexingFragment": .indexingFragment
            case "searchFragment": .searchFragment
            case "inlineDocumentTemplate": .inlineDocumentTemplate
            case "inlineFragment": .inlineFragment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .documentTemplate: "documentTemplate"
        case .chatDocumentTemplate: "chatDocumentTemplate"
        case .indexingFragment: "indexingFragment"
        case .searchFragment: "searchFragment"
        case .inlineDocumentTemplate: "inlineDocumentTemplate"
        case .inlineFragment: "inlineFragment"
        case .other(let value): value
        }
    }
}

extension Meilisearch.RenderQueryTemplate {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case documentTemplate
        case chatDocumentTemplate
        case indexingFragment
        case searchFragment
        case inlineDocumentTemplate
        case inlineFragment
        case other(String)
    }
}
