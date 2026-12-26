public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ChatCompletionRequestToolMessageContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Meilisearch.ChatCompletionRequestToolMessageContent.List])
        case other(JSON)
    }
}

extension Meilisearch.ChatCompletionRequestToolMessageContent.List.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestToolMessageContent.List {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Meilisearch.ChatCompletionRequestToolMessageContent {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Meilisearch.ChatCompletionRequestToolMessageContent.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Meilisearch.ChatCompletionRequestToolMessageContent.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ChatCompletionRequestToolMessageContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Meilisearch.ChatCompletionRequestToolMessageContent.List.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: Meilisearch.ChatCompletionRequestToolMessageContent.List.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}
