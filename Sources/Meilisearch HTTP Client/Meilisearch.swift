#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Meilisearch

    extension Meilisearch {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Meilisearch.Key? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let located = client.origin(origin)
            guard let key else { return located }
            return try located.bearer(token: key.description)
        }
    }
#endif
