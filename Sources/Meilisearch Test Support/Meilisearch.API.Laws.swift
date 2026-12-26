public import Meilisearch

extension Meilisearch.API {
    public enum Laws {}
}

extension Meilisearch.API.Laws {
    public static func reads(_ call: Meilisearch.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Meilisearch.API.router)
    }
}
