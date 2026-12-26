public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct TypoTolerance: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var typoTolerance: Meilisearch.Path.Index.Settings.TypoTolerance { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.TypoTolerance {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.TypoSettings { try await self.contract.indexes.settings.typoTolerance.get(indexUid: self.indexUid) }

    public func update(
        enabled: Bool? = nil,
        minWordSizeForTypos: Meilisearch.MinWordSizeTyposSetting? = nil,
        disableOnWords: [String]? = nil,
        disableOnAttributes: [String]? = nil,
        disableOnNumbers: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.typoTolerance.update(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Request.Update(
                enabled: enabled,
                minWordSizeForTypos: minWordSizeForTypos,
                disableOnWords: disableOnWords,
                disableOnAttributes: disableOnAttributes,
                disableOnNumbers: disableOnNumbers
            )
        )
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.typoTolerance.delete(indexUid: self.indexUid) }
}
