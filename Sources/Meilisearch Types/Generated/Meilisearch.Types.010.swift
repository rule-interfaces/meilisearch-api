public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ChatCompletionToolChoiceOption: Hashable, Sendable, JSON.Coded {
        indirect case choice(Meilisearch.ChatCompletionToolChoiceOption.Choice)
        indirect case object(Meilisearch.ChatCompletionToolChoiceOption.Object)
        case other(JSON)
    }
}

extension Meilisearch.ChatCompletionToolChoiceOption.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ChatCompletionToolChoiceOption {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try Meilisearch.ChatCompletionToolChoiceOption.Choice.coder.parse(json: json))
                }
                if json.isObject && Meilisearch.has(json, ["named"]) { return .object(try Meilisearch.ChatCompletionToolChoiceOption.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Meilisearch.ChatCompletionToolChoiceOption.Choice.coder.json(value)
                case .object(let value): try Meilisearch.ChatCompletionToolChoiceOption.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ChatCompletionToolChoiceOption {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension Meilisearch.ChatCompletionToolChoiceOption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var named: Meilisearch.ChatCompletionNamedToolChoice

        public init(named: Meilisearch.ChatCompletionNamedToolChoice) {
            self.named = named
        }
    }
}
