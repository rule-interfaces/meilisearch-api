import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportData: Hashable, Sendable, JSON.Coded {
        @Named("remoteName")
        public var remoteName: String
        @Named("documentCount")
        public var documentCount: Int64
        @Named("indexName")
        public var indexName: String?

        public init(remoteName: String, documentCount: Int64, indexName: String? = nil) {
            self.remoteName = remoteName
            self.documentCount = documentCount
            self.indexName = indexName
        }
    }
}
