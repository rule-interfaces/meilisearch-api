import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remote: Hashable, Sendable, JSON.Coded {
        public var url: String?
        @Named("searchApiKey")
        public var searchApiKey: String?
        @Named("writeApiKey")
        public var writeApiKey: String?

        public init(url: String? = nil, searchApiKey: String? = nil, writeApiKey: String? = nil) {
            self.url = url
            self.searchApiKey = searchApiKey
            self.writeApiKey = writeApiKey
        }
    }
}
