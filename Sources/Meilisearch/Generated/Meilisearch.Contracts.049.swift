public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var stderr: MeilisearchContracts.API.Logs.Stderr { get }
            var stream: MeilisearchContracts.API.Logs.Stream { get }
        }
    }
}

extension MeilisearchContracts.API.Logs: HTTP.Interface {}
