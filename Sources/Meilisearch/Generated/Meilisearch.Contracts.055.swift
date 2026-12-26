public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RenderTemplate: RenderTemplate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.RenderTemplate.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.RenderResult
        }
    }
}

extension MeilisearchContracts.API.RenderTemplate: HTTP.Interface {}

extension MeilisearchContracts.API.RenderTemplate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "render-template"
        HTTP.Body.json(MeilisearchContracts.API.RenderTemplate.Request.Create.self)
    }
}

extension MeilisearchContracts.API.RenderTemplate {
    public enum Request {}
}

extension MeilisearchContracts.API.RenderTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var template: Meilisearch.RenderQueryTemplate
        public var input: Meilisearch.RenderQueryInput?

        public init(template: Meilisearch.RenderQueryTemplate, input: Meilisearch.RenderQueryInput? = nil) {
            self.template = template
            self.input = input
        }
    }
}
