import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldPage: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.FieldPage.Results]
        public var offset: Int64
        public var limit: Int64
        public var total: Int64

        public init(results: [Meilisearch.FieldPage.Results], offset: Int64, limit: Int64, total: Int64) {
            self.results = results
            self.offset = offset
            self.limit = limit
            self.total = total
        }
    }
}

extension Meilisearch.FieldPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var displayed: Meilisearch.FieldDisplayConfig
        public var searchable: Meilisearch.FieldSearchConfig
        public var sortable: Meilisearch.FieldSortableConfig
        public var distinct: Meilisearch.FieldDistinctConfig
        @Named("rankingRule")
        public var rankingRule: Meilisearch.FieldRankingRuleConfig
        public var filterable: Meilisearch.FieldFilterableConfig
        public var localized: Meilisearch.FieldLocalizedConfig

        public init(
            name: String,
            displayed: Meilisearch.FieldDisplayConfig,
            searchable: Meilisearch.FieldSearchConfig,
            sortable: Meilisearch.FieldSortableConfig,
            distinct: Meilisearch.FieldDistinctConfig,
            rankingRule: Meilisearch.FieldRankingRuleConfig,
            filterable: Meilisearch.FieldFilterableConfig,
            localized: Meilisearch.FieldLocalizedConfig
        ) {
            self.name = name
            self.displayed = displayed
            self.searchable = searchable
            self.sortable = sortable
            self.distinct = distinct
            self.rankingRule = rankingRule
            self.filterable = filterable
            self.localized = localized
        }
    }
}
