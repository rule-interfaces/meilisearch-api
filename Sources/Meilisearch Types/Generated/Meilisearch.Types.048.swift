import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexStats: Hashable, Sendable, JSON.Coded {
        @Named("numberOfDocuments")
        public var numberOfDocuments: Int64
        @Named("indexSize")
        public var indexSize: Meilisearch.Size
        @Named("usedIndexSize")
        public var usedIndexSize: Meilisearch.Size
        @Named("rawDocumentDbSize")
        public var rawDocumentDbSize: Meilisearch.Size
        @Named("avgDocumentSize")
        public var avgDocumentSize: Meilisearch.Size
        @Named("isIndexing")
        public var isIndexing: Bool
        @Named("fieldDistribution")
        public var fieldDistribution: [String: Int64]
        @Named("internalDatabaseSizes")
        public var internalDatabaseSizes: [String: Meilisearch.Size]?
        @Named("numberOfEmbeddings")
        public var numberOfEmbeddings: Int64?
        @Named("numberOfEmbeddedDocuments")
        public var numberOfEmbeddedDocuments: Int64?

        public init(
            numberOfDocuments: Int64,
            indexSize: Meilisearch.Size,
            usedIndexSize: Meilisearch.Size,
            rawDocumentDbSize: Meilisearch.Size,
            avgDocumentSize: Meilisearch.Size,
            isIndexing: Bool,
            fieldDistribution: [String: Int64],
            internalDatabaseSizes: [String: Meilisearch.Size]? = nil,
            numberOfEmbeddings: Int64? = nil,
            numberOfEmbeddedDocuments: Int64? = nil
        ) {
            self.numberOfDocuments = numberOfDocuments
            self.indexSize = indexSize
            self.usedIndexSize = usedIndexSize
            self.rawDocumentDbSize = rawDocumentDbSize
            self.avgDocumentSize = avgDocumentSize
            self.isIndexing = isIndexing
            self.fieldDistribution = fieldDistribution
            self.internalDatabaseSizes = internalDatabaseSizes
            self.numberOfEmbeddings = numberOfEmbeddings
            self.numberOfEmbeddedDocuments = numberOfEmbeddedDocuments
        }
    }
}
