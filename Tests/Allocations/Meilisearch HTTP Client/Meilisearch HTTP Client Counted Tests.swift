#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Meilisearch
    import Meilisearch_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client of an instance with its key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "http://localhost:7700")
            let key: Meilisearch.Key = "key"
            Self.record("Meilisearch.client(at:key:over:)", expected: 8) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Meilisearch.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
