import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum QueryWordsConditionOutcome: Hashable, Sendable, JSON.Coded {
        indirect case choice(Meilisearch.QueryWordsConditionOutcome.Choice)
        indirect case object(Meilisearch.QueryWordsConditionOutcome.Object)
        case other(JSON)
    }
}

extension Meilisearch.QueryWordsConditionOutcome.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "satisfied": .satisfied
            case "noConstraint": .noConstraint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .satisfied: "satisfied"
        case .noConstraint: "noConstraint"
        case .other(let value): value
        }
    }
}

extension Meilisearch.QueryWordsConditionOutcome.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissingWord: Hashable, Sendable, JSON.Coded {
        public var word: String

        public init(word: String) {
            self.word = word
        }
    }
}

extension Meilisearch.QueryWordsConditionOutcome {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("satisfied"), .string("noConstraint")].contains(json) { return .choice(try Meilisearch.QueryWordsConditionOutcome.Choice.coder.parse(json: json)) }
                if json.isObject && Meilisearch.has(json, ["missingWord"]) { return .object(try Meilisearch.QueryWordsConditionOutcome.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Meilisearch.QueryWordsConditionOutcome.Choice.coder.json(value)
                case .object(let value): try Meilisearch.QueryWordsConditionOutcome.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.QueryWordsConditionOutcome {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case satisfied
        case noConstraint
        case other(String)
    }
}

extension Meilisearch.QueryWordsConditionOutcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("missingWord")
        public var missingWord: Meilisearch.QueryWordsConditionOutcome.Object.MissingWord

        public init(missingWord: Meilisearch.QueryWordsConditionOutcome.Object.MissingWord) {
            self.missingWord = missingWord
        }
    }
}
