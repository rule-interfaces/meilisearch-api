import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFieldsFilter: Hashable, Sendable, JSON.Coded {
        @Named("attributePatterns")
        public var attributePatterns: [String]?
        public var displayed: Bool?
        public var searchable: Bool?
        public var sortable: Bool?
        public var distinct: Bool?
        @Named("rankingRule")
        public var rankingRule: Bool?
        public var filterable: Bool?

        public init(
            attributePatterns: [String]? = nil,
            displayed: Bool? = nil,
            searchable: Bool? = nil,
            sortable: Bool? = nil,
            distinct: Bool? = nil,
            rankingRule: Bool? = nil,
            filterable: Bool? = nil
        ) {
            self.attributePatterns = attributePatterns
            self.displayed = displayed
            self.searchable = searchable
            self.sortable = sortable
            self.distinct = distinct
            self.rankingRule = rankingRule
            self.filterable = filterable
        }
    }
}
