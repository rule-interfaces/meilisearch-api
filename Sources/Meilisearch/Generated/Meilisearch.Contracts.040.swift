import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TypoTolerance: TypoTolerance.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.TypoSettings
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.TypoTolerance: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/typo-tolerance"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings/typo-tolerance"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/typo-tolerance"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.TypoTolerance {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("minWordSizeForTypos")
        public var minWordSizeForTypos: Meilisearch.MinWordSizeTyposSetting?
        @Named("disableOnWords")
        public var disableOnWords: [String]?
        @Named("disableOnAttributes")
        public var disableOnAttributes: [String]?
        @Named("disableOnNumbers")
        public var disableOnNumbers: Bool?

        public init(
            enabled: Bool? = nil,
            minWordSizeForTypos: Meilisearch.MinWordSizeTyposSetting? = nil,
            disableOnWords: [String]? = nil,
            disableOnAttributes: [String]? = nil,
            disableOnNumbers: Bool? = nil
        ) {
            self.enabled = enabled
            self.minWordSizeForTypos = minWordSizeForTypos
            self.disableOnWords = disableOnWords
            self.disableOnAttributes = disableOnAttributes
            self.disableOnNumbers = disableOnNumbers
        }
    }
}
