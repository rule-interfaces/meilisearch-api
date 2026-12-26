import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ChatCompletionFunctionCall: Hashable, Sendable, JSON.Coded {
        indirect case choice(Meilisearch.ChatCompletionFunctionCall.Choice)
        indirect case object(Meilisearch.ChatCompletionFunctionCall.Object)
        case other(JSON)
    }
}

extension Meilisearch.ChatCompletionFunctionCall.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ChatCompletionFunctionCall.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Meilisearch.ChatCompletionFunctionCall {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Meilisearch.has(json, ["Function"]) { return .object(try Meilisearch.ChatCompletionFunctionCall.Object.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto")].contains(json) { return .choice(try Meilisearch.ChatCompletionFunctionCall.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Meilisearch.ChatCompletionFunctionCall.Choice.coder.json(value)
                case .object(let value): try Meilisearch.ChatCompletionFunctionCall.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ChatCompletionFunctionCall {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case other(String)
    }
}

extension Meilisearch.ChatCompletionFunctionCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("Function")
        public var function: Meilisearch.ChatCompletionFunctionCall.Object.Function

        public init(function: Meilisearch.ChatCompletionFunctionCall.Object.Function) {
            self.function = function
        }
    }
}
