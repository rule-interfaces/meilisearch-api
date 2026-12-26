import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var chat: MeilisearchContracts.API.Indexes.Settings.Chat { get }
            var dictionary: MeilisearchContracts.API.Indexes.Settings.Dictionary { get }
            var displayedAttributes: MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes { get }
            var distinctAttribute: MeilisearchContracts.API.Indexes.Settings.DistinctAttribute { get }
            var embedders: MeilisearchContracts.API.Indexes.Settings.Embedders { get }
            var facetSearch: MeilisearchContracts.API.Indexes.Settings.FacetSearch { get }
            var faceting: MeilisearchContracts.API.Indexes.Settings.Faceting { get }
            var filterableAttributes: MeilisearchContracts.API.Indexes.Settings.FilterableAttributes { get }
            var foreignKeys: MeilisearchContracts.API.Indexes.Settings.ForeignKeys { get }
            var localizedAttributes: MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes { get }
            var nonSeparatorTokens: MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens { get }
            var pagination: MeilisearchContracts.API.Indexes.Settings.Pagination { get }
            var prefixSearch: MeilisearchContracts.API.Indexes.Settings.PrefixSearch { get }
            var proximityPrecision: MeilisearchContracts.API.Indexes.Settings.ProximityPrecision { get }
            var rankingRules: MeilisearchContracts.API.Indexes.Settings.RankingRules { get }
            var searchCutoffMs: MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs { get }
            var searchableAttributes: MeilisearchContracts.API.Indexes.Settings.SearchableAttributes { get }
            var separatorTokens: MeilisearchContracts.API.Indexes.Settings.SeparatorTokens { get }
            var sortableAttributes: MeilisearchContracts.API.Indexes.Settings.SortableAttributes { get }
            var stopWords: MeilisearchContracts.API.Indexes.Settings.StopWords { get }
            var synonyms: MeilisearchContracts.API.Indexes.Settings.Synonyms { get }
            var typoTolerance: MeilisearchContracts.API.Indexes.Settings.TypoTolerance { get }
            var wordPosition: MeilisearchContracts.API.Indexes.Settings.WordPosition { get }
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.Settings
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings"
    }
}

extension MeilisearchContracts.API.Indexes.Settings {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var prefixSearch: MeilisearchContracts.API.Indexes.Settings.Request.Update.PrefixSearch?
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
            prefixSearch: MeilisearchContracts.API.Indexes.Settings.Request.Update.PrefixSearch? = nil,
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

extension MeilisearchContracts.API.Indexes.Settings.Request.Update.PrefixSearch {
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

extension MeilisearchContracts.API.Indexes.Settings.Request.Update {
    public enum PrefixSearch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexingTime
        case disabled
        case other(String)
    }
}
