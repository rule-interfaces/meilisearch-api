import Meilisearch
import Testing

@Suite struct `Meilisearch.Key Tests` {}

extension `Meilisearch.Key Tests` {
    @Test
    func `a key read from text is that text, and describes itself as it`() {
        let text: Swift.String = "secret"
        let key = Meilisearch.Key(text)

        #expect(key == Meilisearch.Key(rawValue: text))
        #expect(key.description == text)
    }
}
