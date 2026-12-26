import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderQueryInput: Hashable, Sendable, JSON.Coded {
        public var kind: Meilisearch.RenderQueryInput.Kind
        @Named("indexUid")
        public var indexUid: String?
        public var id: String?
        public var inline: JSON?

        public init(kind: Meilisearch.RenderQueryInput.Kind, indexUid: String? = nil, id: String? = nil, inline: JSON? = nil) {
            self.kind = kind
            self.indexUid = indexUid
            self.id = id
            self.inline = inline
        }
    }
}

extension Meilisearch.RenderQueryInput.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indexDocument": .indexDocument
            case "inlineDocument": .inlineDocument
            case "inlineSearch": .inlineSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexDocument: "indexDocument"
        case .inlineDocument: "inlineDocument"
        case .inlineSearch: "inlineSearch"
        case .other(let value): value
        }
    }
}

extension Meilisearch.RenderQueryInput {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexDocument
        case inlineDocument
        case inlineSearch
        case other(String)
    }
}
