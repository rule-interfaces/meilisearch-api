public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookWithMetadataRedactedAuthorization: Hashable, Sendable, JSON.Coded {
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("isEditable")
        public var isEditable: Bool
        public var url: String?
        public var headers: [String: String]?

        public init(uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, isEditable: Bool, url: String? = nil, headers: [String: String]? = nil) {
            self.uuid = uuid
            self.isEditable = isEditable
            self.url = url
            self.headers = headers
        }
    }
}
