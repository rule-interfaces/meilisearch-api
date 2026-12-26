public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookResults: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.WebhookWithMetadataRedactedAuthorization]

        public init(results: [Meilisearch.WebhookWithMetadataRedactedAuthorization]) {
            self.results = results
        }
    }
}
