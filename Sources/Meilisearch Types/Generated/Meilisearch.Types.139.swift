import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpErrorData: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: Int64
        @Named("errorName")
        public var errorName: String
        @Named("errorType")
        public var errorType: String
        @Named("errorLink")
        public var errorLink: String

        public init(statusCode: Int64, errorName: String, errorType: String, errorLink: String) {
            self.statusCode = statusCode
            self.errorName = errorName
            self.errorType = errorType
            self.errorLink = errorLink
        }
    }
}
