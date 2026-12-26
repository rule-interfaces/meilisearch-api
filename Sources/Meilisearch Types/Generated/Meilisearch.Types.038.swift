import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForeignKey: Hashable, Sendable, JSON.Coded {
        @Named("foreignIndexUid")
        public var foreignIndexUid: String
        @Named("fieldName")
        public var fieldName: String

        public init(foreignIndexUid: String, fieldName: String) {
            self.foreignIndexUid = foreignIndexUid
            self.fieldName = fieldName
        }
    }
}
