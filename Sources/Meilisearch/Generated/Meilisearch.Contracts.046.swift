public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: MeilisearchContracts.API.Keys.Request.ListQuery) async throws(Meilisearch.Failure) -> Meilisearch.KeyPage
            func create(_ request: MeilisearchContracts.API.Keys.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.KeyView
            func get(key: String) async throws(Meilisearch.Failure) -> Meilisearch.KeyView
            func update(key: String, _ request: MeilisearchContracts.API.Keys.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.KeyView
            func delete(key: String) async throws(Meilisearch.Failure)
        }
    }
}

extension MeilisearchContracts.API.Keys: HTTP.Interface {}

extension MeilisearchContracts.API.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        HTTP.Query.form(MeilisearchContracts.API.Keys.Request.ListQuery.self)
    }
}

extension MeilisearchContracts.API.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "keys"
        HTTP.Body.json(MeilisearchContracts.API.Keys.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "keys"
        \.key
    }
}

extension MeilisearchContracts.API.Keys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "keys"
        \.key
        HTTP.Body.json(MeilisearchContracts.API.Keys.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Keys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "keys"
        \.key
    }
}

extension MeilisearchContracts.API.Keys {
    public enum Request {}
}

extension MeilisearchContracts.API.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension MeilisearchContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: [MeilisearchContracts.API.Keys.Request.Create.Actions]
        public var indexes: [String]
        public var description: String?
        public var name: String?
        public var uid: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            actions: [MeilisearchContracts.API.Keys.Request.Create.Actions],
            indexes: [String],
            description: String? = nil,
            name: String? = nil,
            uid: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.actions = actions
            self.indexes = indexes
            self.description = description
            self.name = name
            self.uid = uid
            self.expiresAt = expiresAt
        }
    }
}

extension MeilisearchContracts.API.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}

extension MeilisearchContracts.API.Keys.Request.Create.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "search": .search
            case "documents.*": .documents
            case "documents.add": .documentsAdd
            case "documents.get": .documentsGet
            case "documents.delete": .documentsDelete
            case "indexes.*": .indexes
            case "indexes.create": .indexesCreate
            case "indexes.get": .indexesGet
            case "indexes.update": .indexesUpdate
            case "indexes.delete": .indexesDelete
            case "indexes.swap": .indexesSwap
            case "tasks.*": .tasks
            case "tasks.cancel": .tasksCancel
            case "tasks.delete": .tasksDelete
            case "tasks.get": .tasksGet
            case "settings.*": .settings
            case "settings.get": .settingsGet
            case "settings.update": .settingsUpdate
            case "stats.*": .stats
            case "stats.get": .statsGet
            case "metrics.*": .metrics
            case "metrics.get": .metricsGet
            case "dumps.*": .dumps
            case "dumps.create": .dumpsCreate
            case "snapshots.*": .snapshots
            case "snapshots.create": .snapshotsCreate
            case "version": .version
            case "keys.create": .keysCreate
            case "keys.get": .keysGet
            case "keys.update": .keysUpdate
            case "keys.delete": .keysDelete
            case "experimental.get": .experimentalGet
            case "experimental.update": .experimentalUpdate
            case "export": .export
            case "network.get": .networkGet
            case "network.update": .networkUpdate
            case "chatCompletions": .chatCompletions
            case "chats.*": .chats
            case "chats.get": .chatsGet
            case "chats.delete": .chatsDelete
            case "chatsSettings.*": .chatsSettings
            case "chatsSettings.get": .chatsSettingsGet
            case "chatsSettings.update": .chatsSettingsUpdate
            case "*.get": .get
            case "webhooks.get": .webhooksGet
            case "webhooks.update": .webhooksUpdate
            case "webhooks.delete": .webhooksDelete
            case "webhooks.create": .webhooksCreate
            case "webhooks.*": .webhooks
            case "indexes.compact": .indexesCompact
            case "fields.post": .fieldsPost
            case "tasks.compact": .tasksCompact
            case "dynamicSearchRules.get": .dynamicSearchRulesGet
            case "dynamicSearchRules.create": .dynamicSearchRulesCreate
            case "dynamicSearchRules.update": .dynamicSearchRulesUpdate
            case "dynamicSearchRules.delete": .dynamicSearchRulesDelete
            case "dynamicSearchRules.*": .dynamicSearchRules
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .search: "search"
        case .documents: "documents.*"
        case .documentsAdd: "documents.add"
        case .documentsGet: "documents.get"
        case .documentsDelete: "documents.delete"
        case .indexes: "indexes.*"
        case .indexesCreate: "indexes.create"
        case .indexesGet: "indexes.get"
        case .indexesUpdate: "indexes.update"
        case .indexesDelete: "indexes.delete"
        case .indexesSwap: "indexes.swap"
        case .tasks: "tasks.*"
        case .tasksCancel: "tasks.cancel"
        case .tasksDelete: "tasks.delete"
        case .tasksGet: "tasks.get"
        case .settings: "settings.*"
        case .settingsGet: "settings.get"
        case .settingsUpdate: "settings.update"
        case .stats: "stats.*"
        case .statsGet: "stats.get"
        case .metrics: "metrics.*"
        case .metricsGet: "metrics.get"
        case .dumps: "dumps.*"
        case .dumpsCreate: "dumps.create"
        case .snapshots: "snapshots.*"
        case .snapshotsCreate: "snapshots.create"
        case .version: "version"
        case .keysCreate: "keys.create"
        case .keysGet: "keys.get"
        case .keysUpdate: "keys.update"
        case .keysDelete: "keys.delete"
        case .experimentalGet: "experimental.get"
        case .experimentalUpdate: "experimental.update"
        case .export: "export"
        case .networkGet: "network.get"
        case .networkUpdate: "network.update"
        case .chatCompletions: "chatCompletions"
        case .chats: "chats.*"
        case .chatsGet: "chats.get"
        case .chatsDelete: "chats.delete"
        case .chatsSettings: "chatsSettings.*"
        case .chatsSettingsGet: "chatsSettings.get"
        case .chatsSettingsUpdate: "chatsSettings.update"
        case .get: "*.get"
        case .webhooksGet: "webhooks.get"
        case .webhooksUpdate: "webhooks.update"
        case .webhooksDelete: "webhooks.delete"
        case .webhooksCreate: "webhooks.create"
        case .webhooks: "webhooks.*"
        case .indexesCompact: "indexes.compact"
        case .fieldsPost: "fields.post"
        case .tasksCompact: "tasks.compact"
        case .dynamicSearchRulesGet: "dynamicSearchRules.get"
        case .dynamicSearchRulesCreate: "dynamicSearchRules.create"
        case .dynamicSearchRulesUpdate: "dynamicSearchRules.update"
        case .dynamicSearchRulesDelete: "dynamicSearchRules.delete"
        case .dynamicSearchRules: "dynamicSearchRules.*"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Keys.Request.Create {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case search
        case documents
        case documentsAdd
        case documentsGet
        case documentsDelete
        case indexes
        case indexesCreate
        case indexesGet
        case indexesUpdate
        case indexesDelete
        case indexesSwap
        case tasks
        case tasksCancel
        case tasksDelete
        case tasksGet
        case settings
        case settingsGet
        case settingsUpdate
        case stats
        case statsGet
        case metrics
        case metricsGet
        case dumps
        case dumpsCreate
        case snapshots
        case snapshotsCreate
        case version
        case keysCreate
        case keysGet
        case keysUpdate
        case keysDelete
        case experimentalGet
        case experimentalUpdate
        case export
        case networkGet
        case networkUpdate
        case chatCompletions
        case chats
        case chatsGet
        case chatsDelete
        case chatsSettings
        case chatsSettingsGet
        case chatsSettingsUpdate
        case get
        case webhooksGet
        case webhooksUpdate
        case webhooksDelete
        case webhooksCreate
        case webhooks
        case indexesCompact
        case fieldsPost
        case tasksCompact
        case dynamicSearchRulesGet
        case dynamicSearchRulesCreate
        case dynamicSearchRulesUpdate
        case dynamicSearchRulesDelete
        case dynamicSearchRules
        case other(String)
    }
}
