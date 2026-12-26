import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import JSON
import Meilisearch
import Meilisearch_Test_Support
import Testing

@Suite struct `Meilisearch.API Tests` {}

extension `Meilisearch.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Meilisearch.Path {
        Meilisearch.Path(
            Meilisearch.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a search of many indexes gives the results of each, or one federated result`() async throws {
        let each = Self.answering(.ok, #"{"results":[{"indexUid":"movies","hits":[],"query":"a","processingTimeMs":1,"limit":20,"offset":0,"estimatedTotalHits":0}]}"#)
        let one = Self.answering(.ok, #"{"hits":[],"processingTimeMs":1,"limit":20,"offset":0,"estimatedTotalHits":0}"#)

        _ = try await each.multiSearch.create(queries: [])
        _ = try await one.multiSearch.create(queries: [])
    }

    @Test
    func `an unset setting is read as nothing`() async throws {
        #expect(try await Self.answering(.ok, "null").index("movies").settings.distinctAttribute.get() == nil)
    }

    @Test
    func `a refusal gives Meilisearch's code, type and words`() async {
        let body = #"{"message":"Index `movies` not found.","code":"index_not_found","type":"invalid_request","link":"https://docs.meilisearch.com/errors#index_not_found"}"#

        await #expect(throws: Meilisearch.Failure.refused(.notFound, code: "index_not_found", type: "invalid_request", reason: "Index `movies` not found.")) {
            _ = try await Self.answering(.notFound, body).index("movies").get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Meilisearch.Failure.refused(.badRequest, code: "bad_request", type: "invalid_request", reason: "no")
        var response = HTTP.Router.Response(status: .ok)
        try Meilisearch.Failure.refusal.serialize(failure, into: &response)

        #expect(try Meilisearch.Failure.refusal.parse(&response) == failure)
    }

    @Test(arguments: [
        (Meilisearch.API.Call.indexes(.get(.init(indexUid: "movies"))), "/indexes/movies"),
        (Meilisearch.API.Call.tasks(.stream(.get(.init(.init())))), "/tasks/stream"),
    ])
    func `calls with similar addresses are each read back`(call: Meilisearch.API.Call, reference: Swift.String) throws {
        #expect(try Meilisearch.API.router.request(for: call).target.reference == reference)
        #expect(try Meilisearch.API.Laws.reads(call))
    }
}

extension `Meilisearch.API Tests` {
    @Test
    func `the parts of a chat reply are read, and the stream is asked for`() async throws {
        let call = Meilisearch.API.Call.chats(.chat(.completions(.create(.init(workspaceUid: "movies", .init(messages: [], model: "m"))))))
        let sent = try Meilisearch.API.router.request(for: call)

        #expect(sent.target.reference == "/chats/movies/chat/completions")
        #expect(Self.text(sent.content).contains(#""stream":true"#))
        let part = try Meilisearch.ChatCompletionChunk.coder.parse(
            json: Self.json(#"{"id":"1","object":"chat.completion.chunk","created":1,"model":"m","choices":[{"index":0,"delta":{"content":"Hi"},"finish_reason":null}]}"#)
        )
        #expect(part.choices.first?.delta.content == "Hi")
    }
}
