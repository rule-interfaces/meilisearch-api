import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("displayedAttributes")
        public var displayedAttributes: [String]?
        @Named("searchableAttributes")
        public var searchableAttributes: [String]?
        @Named("filterableAttributes")
        public var filterableAttributes: [Meilisearch.FilterableAttributesRule]?
        @Named("sortableAttributes")
        public var sortableAttributes: [String]?
        @Named("foreignKeys")
        public var foreignKeys: [Meilisearch.ForeignKey]?
        @Named("rankingRules")
        public var rankingRules: [String]?
        @Named("stopWords")
        public var stopWords: [String]?
        @Named("nonSeparatorTokens")
        public var nonSeparatorTokens: [String]?
        @Named("separatorTokens")
        public var separatorTokens: [String]?
        public var dictionary: [String]?
        public var synonyms: [String: [String]]?
        @Named("distinctAttribute")
        public var distinctAttribute: String?
        @Named("proximityPrecision")
        public var proximityPrecision: String?
        @Named("typoTolerance")
        public var typoTolerance: Meilisearch.TypoSettings?
        @Named("wordPosition")
        public var wordPosition: Meilisearch.WordPositionSettings?
        public var faceting: Meilisearch.FacetingSettings?
        public var pagination: Meilisearch.PaginationSettings?
        public var embedders: [String: Meilisearch.EmbeddingSettings]?
        @Named("searchCutoffMs")
        public var searchCutoffMs: Int64?
        @Named("localizedAttributes")
        public var localizedAttributes: [Meilisearch.LocalizedAttributesRuleView]?
        @Named("facetSearch")
        public var facetSearch: Bool?
        @Named("prefixSearch")
        public var prefixSearch: Meilisearch.Settings.PrefixSearch?
        public var chat: Meilisearch.ChatSettings?

        public init(
            displayedAttributes: [String]? = nil,
            searchableAttributes: [String]? = nil,
            filterableAttributes: [Meilisearch.FilterableAttributesRule]? = nil,
            sortableAttributes: [String]? = nil,
            foreignKeys: [Meilisearch.ForeignKey]? = nil,
            rankingRules: [String]? = nil,
            stopWords: [String]? = nil,
            nonSeparatorTokens: [String]? = nil,
            separatorTokens: [String]? = nil,
            dictionary: [String]? = nil,
            synonyms: [String: [String]]? = nil,
            distinctAttribute: String? = nil,
            proximityPrecision: String? = nil,
            typoTolerance: Meilisearch.TypoSettings? = nil,
            wordPosition: Meilisearch.WordPositionSettings? = nil,
            faceting: Meilisearch.FacetingSettings? = nil,
            pagination: Meilisearch.PaginationSettings? = nil,
            embedders: [String: Meilisearch.EmbeddingSettings]? = nil,
            searchCutoffMs: Int64? = nil,
            localizedAttributes: [Meilisearch.LocalizedAttributesRuleView]? = nil,
            facetSearch: Bool? = nil,
            prefixSearch: Meilisearch.Settings.PrefixSearch? = nil,
            chat: Meilisearch.ChatSettings? = nil
        ) {
            self.displayedAttributes = displayedAttributes
            self.searchableAttributes = searchableAttributes
            self.filterableAttributes = filterableAttributes
            self.sortableAttributes = sortableAttributes
            self.foreignKeys = foreignKeys
            self.rankingRules = rankingRules
            self.stopWords = stopWords
            self.nonSeparatorTokens = nonSeparatorTokens
            self.separatorTokens = separatorTokens
            self.dictionary = dictionary
            self.synonyms = synonyms
            self.distinctAttribute = distinctAttribute
            self.proximityPrecision = proximityPrecision
            self.typoTolerance = typoTolerance
            self.wordPosition = wordPosition
            self.faceting = faceting
            self.pagination = pagination
            self.embedders = embedders
            self.searchCutoffMs = searchCutoffMs
            self.localizedAttributes = localizedAttributes
            self.facetSearch = facetSearch
            self.prefixSearch = prefixSearch
            self.chat = chat
        }
    }
}

extension Meilisearch.Settings.PrefixSearch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indexingTime": .indexingTime
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexingTime: "indexingTime"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Meilisearch.Settings {
    public enum PrefixSearch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexingTime
        case disabled
        case other(String)
    }
}
