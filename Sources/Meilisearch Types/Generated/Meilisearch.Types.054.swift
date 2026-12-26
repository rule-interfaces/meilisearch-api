public import Coder
import Coder_Macros
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyPage: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.KeyPage.Results]
        public var offset: Int64
        public var limit: Int64
        public var total: Int64

        public init(results: [Meilisearch.KeyPage.Results], offset: Int64, limit: Int64, total: Int64) {
            self.results = results
            self.offset = offset
            self.limit = limit
            self.total = total
        }
    }
}

extension Meilisearch.KeyPage.Results.Actions {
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

extension Meilisearch.KeyPage.Results {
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

extension Meilisearch.KeyPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var actions: [Meilisearch.KeyPage.Results.Actions]
        public var indexes: [String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        public var description: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            key: String,
            uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            actions: [Meilisearch.KeyPage.Results.Actions],
            indexes: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            description: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.key = key
            self.uid = uid
            self.actions = actions
            self.indexes = indexes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
            self.expiresAt = expiresAt
        }
    }
}
