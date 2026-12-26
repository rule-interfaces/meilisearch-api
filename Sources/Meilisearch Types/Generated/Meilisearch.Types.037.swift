public import JSON

extension Meilisearch {
    public enum FilterableAttributesRule: Hashable, Sendable, JSON.Coded {
        indirect case filterableAttributesPatterns(Meilisearch.FilterableAttributesPatterns)
        indirect case text(String)
        case other(JSON)
    }
}

extension Meilisearch.FilterableAttributesRule {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Meilisearch.has(json, ["attributePatterns"]) { return .filterableAttributesPatterns(try Meilisearch.FilterableAttributesPatterns.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filterableAttributesPatterns(let value): try Meilisearch.FilterableAttributesPatterns.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
