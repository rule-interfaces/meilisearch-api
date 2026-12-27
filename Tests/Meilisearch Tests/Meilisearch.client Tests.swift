#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Meilisearch
    import Meilisearch_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Meilisearch.client Tests` {}

    extension `Meilisearch.client Tests` {
        private static func sent(key: Meilisearch.Key?, _ call: @Sendable (Meilisearch.Path) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(
                    status: .accepted,
                    headers: [],
                    content: #"{"taskUid":1,"indexUid":"movies","status":"enqueued","type":"documentAdditionOrUpdate","enqueuedAt":"2024-08-08T17:05:55Z"}"#.utf8.map(Byte.init(bitPattern:))
                )
            }
            let client = try Meilisearch.client(at: IETF.RFC.`3986`.URI("http://localhost:7700"), key: key, over: network)
            try await call(Meilisearch.Path(Meilisearch.API(over: client)))
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the instance, with the key`() async throws {
            let request = try await Self.sent(key: "key") { _ = try await $0.indexes.create(uid: "movies", primaryKey: "id") }

            #expect(request.method == .post)
            #expect(request.target.reference == "http://localhost:7700/indexes")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"uid":"movies","primaryKey":"id"}"#)
        }

        @Test
        func `documents as CSV are sent with that one content type`() async throws {
            let request = try await Self.sent(key: nil) {
                _ = try await $0.index("movies").documents.createCSV(.init(csvDelimiter: ";"), "id;title".utf8.map(Byte.init(bitPattern:)))
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "http://localhost:7700/indexes/movies/documents?csvDelimiter=;")
            #expect(request.headers[.authorization].isEmpty)
            #expect(request.headers[.contentType].map(\.text) == ["text/csv"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == "id;title")
        }

        @Test
        func `documents as NDJSON are sent as the lines that are given`() async throws {
            let lines = "{\"id\":1}\n{\"id\":2}\n"
            let request = try await Self.sent(key: nil) {
                _ = try await $0.index("movies").documents.createNDJSON(.init(), lines.utf8.map(Byte.init(bitPattern:)))
            }

            #expect(request.headers[.contentType].map(\.text) == ["application/x-ndjson"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == lines)
        }
    }
#endif
