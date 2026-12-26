import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var message: String?
        public var code: String?
        @Named("type")
        public var kind: String?

        public init(message: String? = nil, code: String? = nil, kind: String? = nil) {
            self.message = message
            self.code = code
            self.kind = kind
        }
    }
}
