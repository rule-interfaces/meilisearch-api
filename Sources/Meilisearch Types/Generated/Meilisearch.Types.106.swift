import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterableAttributesPatterns: Hashable, Sendable, JSON.Coded {
        @Named("attributePatterns")
        public var attributePatterns: [String]
        public var features: Meilisearch.FilterableAttributesFeatures?

        public init(attributePatterns: [String], features: Meilisearch.FilterableAttributesFeatures? = nil) {
            self.attributePatterns = attributePatterns
            self.features = features
        }
    }
}
