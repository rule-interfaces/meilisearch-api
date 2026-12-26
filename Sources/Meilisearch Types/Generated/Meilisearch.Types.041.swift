public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum RankingRuleView: Hashable, Sendable, JSON.Coded {
        indirect case choice(Meilisearch.RankingRuleView.Choice)
        indirect case asc(Meilisearch.RankingRuleView.Asc)
        indirect case desc(Meilisearch.RankingRuleView.Desc)
        case other(JSON)
    }
}

extension Meilisearch.RankingRuleView.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "words": .words
            case "typo": .typo
            case "proximity": .proximity
            case "attribute": .attribute
            case "attributeRank": .attributeRank
            case "wordPosition": .wordPosition
            case "sort": .sort
            case "exactness": .exactness
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .words: "words"
        case .typo: "typo"
        case .proximity: "proximity"
        case .attribute: "attribute"
        case .attributeRank: "attributeRank"
        case .wordPosition: "wordPosition"
        case .sort: "sort"
        case .exactness: "exactness"
        case .other(let value): value
        }
    }
}

extension Meilisearch.RankingRuleView {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Meilisearch.has(json, ["asc"]) { return .asc(try Meilisearch.RankingRuleView.Asc.coder.parse(json: json)) }
                if json.isObject && Meilisearch.has(json, ["desc"]) { return .desc(try Meilisearch.RankingRuleView.Desc.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("words"),
                        .string("typo"),
                        .string("proximity"),
                        .string("attribute"),
                        .string("attributeRank"),
                        .string("wordPosition"),
                        .string("sort"),
                        .string("exactness"),
                    ].contains(json)
                {
                    return .choice(try Meilisearch.RankingRuleView.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Meilisearch.RankingRuleView.Choice.coder.json(value)
                case .asc(let value): try Meilisearch.RankingRuleView.Asc.coder.json(value)
                case .desc(let value): try Meilisearch.RankingRuleView.Desc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.RankingRuleView {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case words
        case typo
        case proximity
        case attribute
        case attributeRank
        case wordPosition
        case sort
        case exactness
        case other(String)
    }
}

extension Meilisearch.RankingRuleView {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asc: Hashable, Sendable, JSON.Coded {
        public var asc: String

        public init(asc: String) {
            self.asc = asc
        }
    }
}

extension Meilisearch.RankingRuleView {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Desc: Hashable, Sendable, JSON.Coded {
        public var desc: String

        public init(desc: String) {
            self.desc = desc
        }
    }
}
