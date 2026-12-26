import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Meilisearch.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Meilisearch.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Meilisearch.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Meilisearch.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Meilisearch.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Meilisearch.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code, type: explanation?.kind, reason: explanation?.message)
    }

    public func serialize(_ output: Meilisearch.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let type, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || type != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Meilisearch.Failure.Explanation.coder.serialize(Meilisearch.Failure.Explanation(message: reason, code: code, kind: type), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Meilisearch.Failure.Refusal: Swift.Equatable {}
extension Meilisearch.Failure.Refusal: Swift.Hashable {}
