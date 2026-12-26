public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Meilisearch.Failure) -> Meilisearch.WebhookResults
            func create(_ request: MeilisearchContracts.API.Webhooks.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.WebhookWithMetadataRedactedAuthorization
            func get(uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Meilisearch.Failure) -> Meilisearch.WebhookWithMetadataRedactedAuthorization
            func update(
                uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: MeilisearchContracts.API.Webhooks.Request.Update
            ) async throws(Meilisearch.Failure) -> Meilisearch.WebhookWithMetadataRedactedAuthorization
            func delete(uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Meilisearch.Failure)
        }
    }
}

extension MeilisearchContracts.API.Webhooks: HTTP.Interface {}

extension MeilisearchContracts.API.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
    }
}

extension MeilisearchContracts.API.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhooks"
        HTTP.Body.json(MeilisearchContracts.API.Webhooks.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension MeilisearchContracts.API.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(MeilisearchContracts.API.Webhooks.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "webhooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension MeilisearchContracts.API.Webhooks {
    public enum Request {}
}

extension MeilisearchContracts.API.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var headers: [String: String]?

        public init(url: String? = nil, headers: [String: String]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}

extension MeilisearchContracts.API.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var headers: [String: String]?

        public init(url: String? = nil, headers: [String: String]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}
