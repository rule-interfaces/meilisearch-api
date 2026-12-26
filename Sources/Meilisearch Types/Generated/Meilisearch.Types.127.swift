public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ChatCompletionRequestAssistantMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case text(Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text)
        indirect case refusal(Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal)
        case other(JSON)
    }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .refusal(try Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text.coder.json(value)
                case .refusal(let value): try Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Meilisearch.ChatCompletionRequestAssistantMessageContentPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refusal: Hashable, Sendable, JSON.Coded {
        public var refusal: String
        public let type: Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal.TypeValue

        public init(refusal: String) {
            self.refusal = refusal
            self.type = .refusal
        }

        private init(refusal: String, type: Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal.TypeValue) {
            self.refusal = refusal
            self.type = type
        }
    }
}
