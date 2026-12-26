import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeFacets: Hashable, Sendable, JSON.Coded {
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?

        public init(maxValuesPerFacet: Int64? = nil) {
            self.maxValuesPerFacet = maxValuesPerFacet
        }
    }
}
