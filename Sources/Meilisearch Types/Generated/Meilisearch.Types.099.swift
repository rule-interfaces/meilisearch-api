public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterCondition: Hashable, Sendable, JSON.Coded {
        public var values: JSON?

        public init(values: JSON? = nil) {
            self.values = values
        }
    }
}
