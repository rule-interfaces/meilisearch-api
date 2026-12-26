import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypoSettings: Hashable, Sendable, JSON.Coded {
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
