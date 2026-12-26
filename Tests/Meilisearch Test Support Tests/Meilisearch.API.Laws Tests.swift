import Meilisearch
import Meilisearch_Test_Support
import Testing

@Suite struct `Meilisearch.API.Laws Tests` {}

extension `Meilisearch.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Meilisearch.API.Call = .indexes(.get(.init(indexUid: "movies")))
        let api = Meilisearch.API(sending: { request in
            guard request.target.reference == "/indexes/movies" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"uid":"movies","createdAt":"2024-01-01T00:00:00Z","updatedAt":"2024-01-01T00:00:00Z"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Meilisearch.API.router.request(for: call).target.reference == "/indexes/movies")
        #expect(try Meilisearch.API.Laws.reads(call))
        #expect(try await Meilisearch.Path(api).index("movies").get().uid == "movies")
    }
}
