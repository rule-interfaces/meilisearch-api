public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MeilisearchContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var batches: MeilisearchContracts.API.Batches { get }
            var chats: MeilisearchContracts.API.Chats { get }
            var dumps: MeilisearchContracts.API.Dumps { get }
            var dynamicSearchRules: MeilisearchContracts.API.DynamicSearchRules { get }
            var experimentalFeatures: MeilisearchContracts.API.ExperimentalFeatures { get }
            var export: MeilisearchContracts.API.Export { get }
            var health: MeilisearchContracts.API.Health { get }
            var indexes: MeilisearchContracts.API.Indexes { get }
            var keys: MeilisearchContracts.API.Keys { get }
            var logs: MeilisearchContracts.API.Logs { get }
            var mcp: MeilisearchContracts.API.Mcp { get }
            var metrics: MeilisearchContracts.API.Metrics { get }
            var multiSearch: MeilisearchContracts.API.MultiSearch { get }
            var network: MeilisearchContracts.API.Network { get }
            var renderTemplate: MeilisearchContracts.API.RenderTemplate { get }
            var snapshots: MeilisearchContracts.API.Snapshots { get }
            var stats: MeilisearchContracts.API.Stats { get }
            var swapIndexes: MeilisearchContracts.API.SwapIndexes { get }
            var tasks: MeilisearchContracts.API.Tasks { get }
            var version: MeilisearchContracts.API.Version { get }
            var webhooks: MeilisearchContracts.API.Webhooks { get }
        }
    }
}

extension MeilisearchContracts.API: HTTP.Interface {}
