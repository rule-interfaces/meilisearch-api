import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederationOptions: Hashable, Sendable, JSON.Coded {
        public var weight: Double?
        public var remote: String?
        @Named("queryPosition")
        public var queryPosition: Int64?

        public init(weight: Double? = nil, remote: String? = nil, queryPosition: Int64? = nil) {
            self.weight = weight
            self.remote = remote
            self.queryPosition = queryPosition
        }
    }
}
