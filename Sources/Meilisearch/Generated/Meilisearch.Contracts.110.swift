public import Meilisearch_Types

extension Meilisearch.Path.Index {
    public struct Settings: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index {
    public var settings: Meilisearch.Path.Index.Settings { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.Settings { try await self.contract.indexes.settings.get(indexUid: self.indexUid) }

    public func update(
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
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.update(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Settings.Request.Update(
                displayedAttributes: displayedAttributes,
                searchableAttributes: searchableAttributes,
                filterableAttributes: filterableAttributes,
                sortableAttributes: sortableAttributes,
                foreignKeys: foreignKeys,
                rankingRules: rankingRules,
                stopWords: stopWords,
                nonSeparatorTokens: nonSeparatorTokens,
                separatorTokens: separatorTokens,
                dictionary: dictionary,
                synonyms: synonyms,
                distinctAttribute: distinctAttribute,
                proximityPrecision: proximityPrecision,
                typoTolerance: typoTolerance,
                wordPosition: wordPosition,
                faceting: faceting,
                pagination: pagination,
                embedders: embedders,
                searchCutoffMs: searchCutoffMs,
                localizedAttributes: localizedAttributes,
                facetSearch: facetSearch,
                prefixSearch: prefixSearch,
                chat: chat
            )
        )
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.delete(indexUid: self.indexUid) }
}
