# meilisearch-api

An unofficial interface for the Meilisearch API. Not affiliated with or endorsed by Meilisearch.

The Meilisearch API in Swift, generated from Meilisearch's own OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/meilisearch-api", branch: "main")`
- `.product(name: "Meilisearch", package: "meilisearch-api")`
- `.product(name: "Meilisearch HTTP Client", package: "meilisearch-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Meilisearch Test Support", package: "meilisearch-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Meilisearch` (library)
- `Meilisearch HTTP Client` (library)
- `Meilisearch Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Meilisearch

- `Meilisearch.API` (typealias)
- `Meilisearch.Joined` (struct)
- `Meilisearch.Joined.Fields` (struct)
- `Meilisearch.Joined.Fields.Buffer` (typealias)
- `Meilisearch.Joined.Fields.Failure` (typealias)
- `Meilisearch.Joined.Fields.Input` (typealias)
- `Meilisearch.Joined.Fields.Output` (typealias)
- `Meilisearch.Key` (struct)
- `Meilisearch.Path` (struct)
- `Meilisearch.Path.Batch` (struct)
- `Meilisearch.Path.Batches` (struct)
- `Meilisearch.Path.Batches.Stream` (struct)
- `Meilisearch.Path.Chats` (struct)
- `Meilisearch.Path.Dumps` (struct)
- `Meilisearch.Path.DynamicSearchRules` (struct)
- `Meilisearch.Path.ExperimentalFeatures` (struct)
- `Meilisearch.Path.Export` (struct)
- `Meilisearch.Path.Health` (struct)
- `Meilisearch.Path.Index` (struct)
- `Meilisearch.Path.Index.Document` (struct)
- `Meilisearch.Path.Index.Documents` (struct)
- `Meilisearch.Path.Index.Documents.Delete` (struct)
- `Meilisearch.Path.Index.Documents.DeleteBatch` (struct)
- `Meilisearch.Path.Index.Documents.Edit` (struct)
- `Meilisearch.Path.Index.Documents.Fetch` (struct)
- `Meilisearch.Path.Index.Search` (struct)
- `Meilisearch.Path.Index.Settings` (struct)
- `Meilisearch.Path.Index.Settings.Chat` (struct)
- `Meilisearch.Path.Index.Settings.Dictionary` (struct)
- `Meilisearch.Path.Index.Settings.DisplayedAttributes` (struct)
- `Meilisearch.Path.Index.Settings.DistinctAttribute` (struct)
- `Meilisearch.Path.Index.Settings.Embedders` (struct)
- `Meilisearch.Path.Index.Settings.FacetSearch` (struct)
- `Meilisearch.Path.Index.Settings.Faceting` (struct)
- `Meilisearch.Path.Index.Settings.FilterableAttributes` (struct)
- `Meilisearch.Path.Index.Settings.ForeignKeys` (struct)
- `Meilisearch.Path.Index.Settings.LocalizedAttributes` (struct)
- `Meilisearch.Path.Index.Settings.NonSeparatorTokens` (struct)
- `Meilisearch.Path.Index.Settings.Pagination` (struct)
- `Meilisearch.Path.Index.Settings.PrefixSearch` (struct)
- `Meilisearch.Path.Index.Settings.ProximityPrecision` (struct)
- `Meilisearch.Path.Index.Settings.RankingRules` (struct)
- `Meilisearch.Path.Index.Settings.SearchCutoffMs` (struct)
- `Meilisearch.Path.Index.Settings.SearchableAttributes` (struct)
- `Meilisearch.Path.Index.Settings.SeparatorTokens` (struct)
- `Meilisearch.Path.Index.Settings.SortableAttributes` (struct)
- `Meilisearch.Path.Index.Settings.StopWords` (struct)
- `Meilisearch.Path.Index.Settings.Synonyms` (struct)
- `Meilisearch.Path.Index.Settings.TypoTolerance` (struct)
- `Meilisearch.Path.Index.Settings.WordPosition` (struct)
- `Meilisearch.Path.Index.Similar` (struct)
- `Meilisearch.Path.Index.Stats` (struct)
- `Meilisearch.Path.Indexes` (struct)
- `Meilisearch.Path.Key` (struct)
- `Meilisearch.Path.Keys` (struct)
- `Meilisearch.Path.Logs` (struct)
- `Meilisearch.Path.Logs.Stderr` (struct)
- `Meilisearch.Path.Logs.Stream` (struct)
- `Meilisearch.Path.Mcp` (struct)
- `Meilisearch.Path.Metrics` (struct)
- `Meilisearch.Path.MultiSearch` (struct)
- `Meilisearch.Path.Network` (struct)
- `Meilisearch.Path.Network.Control` (struct)
- `Meilisearch.Path.RenderTemplate` (struct)
- `Meilisearch.Path.Rule` (struct)
- `Meilisearch.Path.Rule.Target` (struct)
- `Meilisearch.Path.Snapshots` (struct)
- `Meilisearch.Path.Stats` (struct)
- `Meilisearch.Path.SwapIndexes` (struct)
- `Meilisearch.Path.Task` (struct)
- `Meilisearch.Path.Task.Documents` (struct)
- `Meilisearch.Path.Tasks` (struct)
- `Meilisearch.Path.Tasks.Cancel` (struct)
- `Meilisearch.Path.Tasks.Compact` (struct)
- `Meilisearch.Path.Tasks.Stream` (struct)
- `Meilisearch.Path.Version` (struct)
- `Meilisearch.Path.Webhook` (struct)
- `Meilisearch.Path.Webhooks` (struct)
- `Meilisearch.Path.Workspace` (struct)
- `Meilisearch.Path.Workspace.Chat` (struct)
- `Meilisearch.Path.Workspace.Chat.Completions` (struct)
- `Meilisearch.Path.Workspace.Settings` (struct)
- `MeilisearchContracts` (enum)
- `MeilisearchContracts.API` (struct)
- `MeilisearchContracts.API.Batches` (struct)
- `MeilisearchContracts.API.Batches.Interface` (protocol)
- `MeilisearchContracts.API.Batches.Request` (enum)
- `MeilisearchContracts.API.Batches.Request.ListQuery` (struct)
- `MeilisearchContracts.API.Batches.Request.ListQuery.Statuses` (enum)
- `MeilisearchContracts.API.Batches.Stream` (struct)
- `MeilisearchContracts.API.Batches.Stream.Get.Part` (typealias)
- `MeilisearchContracts.API.Batches.Stream.Interface` (protocol)
- `MeilisearchContracts.API.Batches.Stream.Request` (enum)
- `MeilisearchContracts.API.Batches.Stream.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Batches.Stream.Request.GetQuery.Statuses` (enum)
- `MeilisearchContracts.API.Chats` (struct)
- `MeilisearchContracts.API.Chats.Chat` (struct)
- `MeilisearchContracts.API.Chats.Chat.Completions` (struct)
- `MeilisearchContracts.API.Chats.Chat.Completions.Create.Part` (typealias)
- `MeilisearchContracts.API.Chats.Chat.Completions.Interface` (protocol)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request` (enum)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request.Create` (struct)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Modalities` (enum)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction` (struct)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction.TypeValue` (enum)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ReasoningEffort` (enum)
- `MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ServiceTier` (enum)
- `MeilisearchContracts.API.Chats.Chat.Interface` (protocol)
- `MeilisearchContracts.API.Chats.Interface` (protocol)
- `MeilisearchContracts.API.Chats.Settings` (struct)
- `MeilisearchContracts.API.Chats.Settings.Interface` (protocol)
- `MeilisearchContracts.API.Chats.Settings.Request` (enum)
- `MeilisearchContracts.API.Chats.Settings.Request.Update` (struct)
- `MeilisearchContracts.API.Chats.Settings.Request.Update.Prompts` (struct)
- `MeilisearchContracts.API.Chats.Settings.Request.Update.Source` (enum)
- `MeilisearchContracts.API.Dumps` (struct)
- `MeilisearchContracts.API.Dumps.Interface` (protocol)
- `MeilisearchContracts.API.DynamicSearchRules` (struct)
- `MeilisearchContracts.API.DynamicSearchRules.Interface` (protocol)
- `MeilisearchContracts.API.DynamicSearchRules.Request` (enum)
- `MeilisearchContracts.API.DynamicSearchRules.Request.List` (struct)
- `MeilisearchContracts.API.DynamicSearchRules.Request.Update` (struct)
- `MeilisearchContracts.API.DynamicSearchRules.Target` (struct)
- `MeilisearchContracts.API.DynamicSearchRules.Target.Interface` (protocol)
- `MeilisearchContracts.API.ExperimentalFeatures` (struct)
- `MeilisearchContracts.API.ExperimentalFeatures.Interface` (protocol)
- `MeilisearchContracts.API.ExperimentalFeatures.Request` (enum)
- `MeilisearchContracts.API.ExperimentalFeatures.Request.Update` (struct)
- `MeilisearchContracts.API.Export` (struct)
- `MeilisearchContracts.API.Export.Interface` (protocol)
- `MeilisearchContracts.API.Export.Request` (enum)
- `MeilisearchContracts.API.Export.Request.Create` (struct)
- `MeilisearchContracts.API.Health` (struct)
- `MeilisearchContracts.API.Health.Interface` (protocol)
- `MeilisearchContracts.API.Indexes` (struct)
- `MeilisearchContracts.API.Indexes.Documents` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Delete` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Delete.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Documents.Delete.Request` (enum)
- `MeilisearchContracts.API.Indexes.Documents.Delete.Request.Create` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Delete.Request.CreateQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.DeleteBatch` (struct)
- `MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Request` (enum)
- `MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Request.CreateQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Edit` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Edit.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Documents.Edit.Request` (enum)
- `MeilisearchContracts.API.Indexes.Documents.Edit.Request.Create` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Edit.Request.CreateQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Fetch` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Fetch.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Documents.Fetch.Request` (enum)
- `MeilisearchContracts.API.Indexes.Documents.Fetch.Request.Create` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Documents.Request` (enum)
- `MeilisearchContracts.API.Indexes.Documents.Request.CreateCSVQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.CreateNDJSONQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.CreateQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.DeleteAllQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.DeleteOneQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.ListQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.UpdateCSVQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.UpdateNDJSONQuery` (struct)
- `MeilisearchContracts.API.Indexes.Documents.Request.UpdateQuery` (struct)
- `MeilisearchContracts.API.Indexes.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Request` (enum)
- `MeilisearchContracts.API.Indexes.Request.Create` (struct)
- `MeilisearchContracts.API.Indexes.Request.FacetSearch` (struct)
- `MeilisearchContracts.API.Indexes.Request.FacetSearch.Locales` (enum)
- `MeilisearchContracts.API.Indexes.Request.FacetSearch.MatchingStrategy` (enum)
- `MeilisearchContracts.API.Indexes.Request.Fields` (struct)
- `MeilisearchContracts.API.Indexes.Request.ListQuery` (struct)
- `MeilisearchContracts.API.Indexes.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Search` (struct)
- `MeilisearchContracts.API.Indexes.Search.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Search.Request` (enum)
- `MeilisearchContracts.API.Indexes.Search.Request.Create` (struct)
- `MeilisearchContracts.API.Indexes.Search.Request.Create.Locales` (enum)
- `MeilisearchContracts.API.Indexes.Search.Request.Create.MatchingStrategy` (enum)
- `MeilisearchContracts.API.Indexes.Search.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Indexes.Search.Request.GetQuery.Locales` (enum)
- `MeilisearchContracts.API.Indexes.Search.Request.GetQuery.MatchingStrategy` (enum)
- `MeilisearchContracts.API.Indexes.Settings` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Chat` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Chat.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Chat.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Chat.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Dictionary` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Dictionary.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes` (struct)
- `MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.DistinctAttribute` (struct)
- `MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Embedders` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Reply` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Pooling` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Source` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Pooling` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Source` (enum)
- `MeilisearchContracts.API.Indexes.Settings.FacetSearch` (struct)
- `MeilisearchContracts.API.Indexes.Settings.FacetSearch.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Faceting` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Faceting.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Faceting.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update.SortFacetValuesBy` (enum)
- `MeilisearchContracts.API.Indexes.Settings.FilterableAttributes` (struct)
- `MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.ForeignKeys` (struct)
- `MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes` (struct)
- `MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens` (struct)
- `MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Pagination` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Pagination.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Pagination.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Pagination.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Settings.PrefixSearch` (struct)
- `MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Reply` (enum)
- `MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Reply.Get` (enum)
- `MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request.ReplaceBody` (enum)
- `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision` (struct)
- `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Reply` (enum)
- `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Reply.Get` (enum)
- `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request.ReplaceBody` (enum)
- `MeilisearchContracts.API.Indexes.Settings.RankingRules` (struct)
- `MeilisearchContracts.API.Indexes.Settings.RankingRules.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Request.Update.PrefixSearch` (enum)
- `MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs` (struct)
- `MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.SearchableAttributes` (struct)
- `MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.SeparatorTokens` (struct)
- `MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.SortableAttributes` (struct)
- `MeilisearchContracts.API.Indexes.Settings.SortableAttributes.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.StopWords` (struct)
- `MeilisearchContracts.API.Indexes.Settings.StopWords.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.Synonyms` (struct)
- `MeilisearchContracts.API.Indexes.Settings.Synonyms.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.TypoTolerance` (struct)
- `MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Settings.WordPosition` (struct)
- `MeilisearchContracts.API.Indexes.Settings.WordPosition.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Settings.WordPosition.Request` (enum)
- `MeilisearchContracts.API.Indexes.Settings.WordPosition.Request.Update` (struct)
- `MeilisearchContracts.API.Indexes.Similar` (struct)
- `MeilisearchContracts.API.Indexes.Similar.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Similar.Request` (enum)
- `MeilisearchContracts.API.Indexes.Similar.Request.Create` (struct)
- `MeilisearchContracts.API.Indexes.Similar.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Indexes.Stats` (struct)
- `MeilisearchContracts.API.Indexes.Stats.Interface` (protocol)
- `MeilisearchContracts.API.Indexes.Stats.Request` (enum)
- `MeilisearchContracts.API.Indexes.Stats.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Indexes.Stats.Request.GetQuery.SizeFormat` (enum)
- `MeilisearchContracts.API.Interface` (protocol)
- `MeilisearchContracts.API.Keys` (struct)
- `MeilisearchContracts.API.Keys.Interface` (protocol)
- `MeilisearchContracts.API.Keys.Request` (enum)
- `MeilisearchContracts.API.Keys.Request.Create` (struct)
- `MeilisearchContracts.API.Keys.Request.Create.Actions` (enum)
- `MeilisearchContracts.API.Keys.Request.ListQuery` (struct)
- `MeilisearchContracts.API.Keys.Request.Update` (struct)
- `MeilisearchContracts.API.Logs` (struct)
- `MeilisearchContracts.API.Logs.Interface` (protocol)
- `MeilisearchContracts.API.Logs.Stderr` (struct)
- `MeilisearchContracts.API.Logs.Stderr.Interface` (protocol)
- `MeilisearchContracts.API.Logs.Stderr.Request` (enum)
- `MeilisearchContracts.API.Logs.Stderr.Request.Create` (struct)
- `MeilisearchContracts.API.Logs.Stream` (struct)
- `MeilisearchContracts.API.Logs.Stream.Interface` (protocol)
- `MeilisearchContracts.API.Logs.Stream.Request` (enum)
- `MeilisearchContracts.API.Logs.Stream.Request.Create` (struct)
- `MeilisearchContracts.API.Logs.Stream.Request.Create.Mode` (enum)
- `MeilisearchContracts.API.Mcp` (struct)
- `MeilisearchContracts.API.Mcp.Interface` (protocol)
- `MeilisearchContracts.API.Mcp.Request` (enum)
- `MeilisearchContracts.API.Mcp.Request.Create` (struct)
- `MeilisearchContracts.API.Metrics` (struct)
- `MeilisearchContracts.API.Metrics.Interface` (protocol)
- `MeilisearchContracts.API.MultiSearch` (struct)
- `MeilisearchContracts.API.MultiSearch.Interface` (protocol)
- `MeilisearchContracts.API.MultiSearch.Reply` (enum)
- `MeilisearchContracts.API.MultiSearch.Reply.Create` (enum)
- `MeilisearchContracts.API.MultiSearch.Request` (enum)
- `MeilisearchContracts.API.MultiSearch.Request.Create` (struct)
- `MeilisearchContracts.API.Network` (struct)
- `MeilisearchContracts.API.Network.Control` (struct)
- `MeilisearchContracts.API.Network.Control.Interface` (protocol)
- `MeilisearchContracts.API.Network.Control.Request` (enum)
- `MeilisearchContracts.API.Network.Control.Request.Create` (struct)
- `MeilisearchContracts.API.Network.Interface` (protocol)
- `MeilisearchContracts.API.Network.Reply` (enum)
- `MeilisearchContracts.API.Network.Reply.UpdateReply` (enum)
- `MeilisearchContracts.API.Network.Request` (enum)
- `MeilisearchContracts.API.Network.Request.Update` (struct)
- `MeilisearchContracts.API.RenderTemplate` (struct)
- `MeilisearchContracts.API.RenderTemplate.Interface` (protocol)
- `MeilisearchContracts.API.RenderTemplate.Request` (enum)
- `MeilisearchContracts.API.RenderTemplate.Request.Create` (struct)
- `MeilisearchContracts.API.Snapshots` (struct)
- `MeilisearchContracts.API.Snapshots.Interface` (protocol)
- `MeilisearchContracts.API.Stats` (struct)
- `MeilisearchContracts.API.Stats.Interface` (protocol)
- `MeilisearchContracts.API.Stats.Request` (enum)
- `MeilisearchContracts.API.Stats.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Stats.Request.GetQuery.SizeFormat` (enum)
- `MeilisearchContracts.API.SwapIndexes` (struct)
- `MeilisearchContracts.API.SwapIndexes.Interface` (protocol)
- `MeilisearchContracts.API.Tasks` (struct)
- `MeilisearchContracts.API.Tasks.Cancel` (struct)
- `MeilisearchContracts.API.Tasks.Cancel.Interface` (protocol)
- `MeilisearchContracts.API.Tasks.Cancel.Request` (enum)
- `MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery` (struct)
- `MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Statuses` (enum)
- `MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Types` (enum)
- `MeilisearchContracts.API.Tasks.Compact` (struct)
- `MeilisearchContracts.API.Tasks.Compact.Interface` (protocol)
- `MeilisearchContracts.API.Tasks.Documents` (struct)
- `MeilisearchContracts.API.Tasks.Documents.Interface` (protocol)
- `MeilisearchContracts.API.Tasks.Interface` (protocol)
- `MeilisearchContracts.API.Tasks.Request` (enum)
- `MeilisearchContracts.API.Tasks.Request.DeleteQuery` (struct)
- `MeilisearchContracts.API.Tasks.Request.DeleteQuery.Statuses` (enum)
- `MeilisearchContracts.API.Tasks.Request.DeleteQuery.Types` (enum)
- `MeilisearchContracts.API.Tasks.Request.ListQuery` (struct)
- `MeilisearchContracts.API.Tasks.Request.ListQuery.Statuses` (enum)
- `MeilisearchContracts.API.Tasks.Stream` (struct)
- `MeilisearchContracts.API.Tasks.Stream.Get.Part` (typealias)
- `MeilisearchContracts.API.Tasks.Stream.Interface` (protocol)
- `MeilisearchContracts.API.Tasks.Stream.Request` (enum)
- `MeilisearchContracts.API.Tasks.Stream.Request.GetQuery` (struct)
- `MeilisearchContracts.API.Tasks.Stream.Request.GetQuery.Statuses` (enum)
- `MeilisearchContracts.API.Version` (struct)
- `MeilisearchContracts.API.Version.Interface` (protocol)
- `MeilisearchContracts.API.Webhooks` (struct)
- `MeilisearchContracts.API.Webhooks.Interface` (protocol)
- `MeilisearchContracts.API.Webhooks.Request` (enum)
- `MeilisearchContracts.API.Webhooks.Request.Create` (struct)
- `MeilisearchContracts.API.Webhooks.Request.Update` (struct)

### Meilisearch_Test_Support

- `MeilisearchContracts.API.Laws` (enum)

### Meilisearch_Types

- `Meilisearch` (enum)
- `Meilisearch.AllBatches` (struct)
- `Meilisearch.AllTasks` (struct)
- `Meilisearch.Alternatives` (struct)
- `Meilisearch.Alternatives.Buffer` (typealias)
- `Meilisearch.Alternatives.Failure` (typealias)
- `Meilisearch.Alternatives.Input` (typealias)
- `Meilisearch.BatchStatsView` (struct)
- `Meilisearch.BatchView` (struct)
- `Meilisearch.Chat` (struct)
- `Meilisearch.ChatCompletionAudio` (struct)
- `Meilisearch.ChatCompletionAudio.Format` (enum)
- `Meilisearch.ChatCompletionAudio.Voice` (enum)
- `Meilisearch.ChatCompletionChunk` (struct)
- `Meilisearch.ChatCompletionChunkChoice` (struct)
- `Meilisearch.ChatCompletionChunkDelta` (struct)
- `Meilisearch.ChatCompletionChunkFunction` (struct)
- `Meilisearch.ChatCompletionChunkToolCall` (struct)
- `Meilisearch.ChatCompletionFunctionCall` (enum)
- `Meilisearch.ChatCompletionFunctionCall.Choice` (enum)
- `Meilisearch.ChatCompletionFunctionCall.Object` (struct)
- `Meilisearch.ChatCompletionFunctionCall.Object.Function` (struct)
- `Meilisearch.ChatCompletionFunctions` (struct)
- `Meilisearch.ChatCompletionMessageToolCall` (struct)
- `Meilisearch.ChatCompletionNamedToolChoice` (struct)
- `Meilisearch.ChatCompletionNamedToolChoice.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestAssistantMessageAudio` (struct)
- `Meilisearch.ChatCompletionRequestAssistantMessageContent` (enum)
- `Meilisearch.ChatCompletionRequestAssistantMessageContentPart` (enum)
- `Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal` (struct)
- `Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Refusal.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text` (struct)
- `Meilisearch.ChatCompletionRequestAssistantMessageContentPart.Text.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestDeveloperMessageContent` (enum)
- `Meilisearch.ChatCompletionRequestMessage` (enum)
- `Meilisearch.ChatCompletionRequestMessage.Assistant` (struct)
- `Meilisearch.ChatCompletionRequestMessage.Assistant.Role` (enum)
- `Meilisearch.ChatCompletionRequestMessage.Developer` (struct)
- `Meilisearch.ChatCompletionRequestMessage.Developer.Role` (enum)
- `Meilisearch.ChatCompletionRequestMessage.Function` (struct)
- `Meilisearch.ChatCompletionRequestMessage.Function.Role` (enum)
- `Meilisearch.ChatCompletionRequestMessage.System` (struct)
- `Meilisearch.ChatCompletionRequestMessage.System.Role` (enum)
- `Meilisearch.ChatCompletionRequestMessage.Tool` (struct)
- `Meilisearch.ChatCompletionRequestMessage.Tool.Role` (enum)
- `Meilisearch.ChatCompletionRequestMessage.User` (struct)
- `Meilisearch.ChatCompletionRequestMessage.User.Role` (enum)
- `Meilisearch.ChatCompletionRequestMessageContentPartText` (struct)
- `Meilisearch.ChatCompletionRequestSystemMessageContent` (enum)
- `Meilisearch.ChatCompletionRequestSystemMessageContent.List` (struct)
- `Meilisearch.ChatCompletionRequestSystemMessageContent.List.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestToolMessageContent` (enum)
- `Meilisearch.ChatCompletionRequestToolMessageContent.List` (struct)
- `Meilisearch.ChatCompletionRequestToolMessageContent.List.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestUserMessageContent` (enum)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart` (enum)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl` (struct)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio` (struct)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio.TypeValue` (enum)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart.Text` (struct)
- `Meilisearch.ChatCompletionRequestUserMessageContentPart.Text.TypeValue` (enum)
- `Meilisearch.ChatCompletionStreamOptions` (struct)
- `Meilisearch.ChatCompletionTool` (struct)
- `Meilisearch.ChatCompletionTool.TypeValue` (enum)
- `Meilisearch.ChatCompletionToolChoiceOption` (enum)
- `Meilisearch.ChatCompletionToolChoiceOption.Choice` (enum)
- `Meilisearch.ChatCompletionToolChoiceOption.Object` (struct)
- `Meilisearch.ChatSearchParams` (struct)
- `Meilisearch.ChatSearchParams.MatchingStrategy` (enum)
- `Meilisearch.ChatSettings` (struct)
- `Meilisearch.ChatWorkspaceSettings` (struct)
- `Meilisearch.ChatWorkspaceSettings.Prompts` (struct)
- `Meilisearch.ChatWorkspaceSettings.Source` (enum)
- `Meilisearch.Chats` (struct)
- `Meilisearch.ClientServerInfo` (struct)
- `Meilisearch.CompletionTokensDetails` (struct)
- `Meilisearch.CompletionUsage` (struct)
- `Meilisearch.ComputedFacets` (struct)
- `Meilisearch.ConditionOutcomes` (struct)
- `Meilisearch.ConditionOutcomes.SatisfiesQueryEmptyCondition` (enum)
- `Meilisearch.ConditionOutcomes.SatisfiesTimeCondition` (enum)
- `Meilisearch.Conditions` (struct)
- `Meilisearch.DbTaskNetwork` (enum)
- `Meilisearch.DbTaskNetwork.ImportFrom` (struct)
- `Meilisearch.DbTaskNetwork.Origin` (struct)
- `Meilisearch.DbTaskNetwork.RemoteTasks` (struct)
- `Meilisearch.DistributionShift` (struct)
- `Meilisearch.DynamicSearchRule` (struct)
- `Meilisearch.DynamicSearchRuleNeedsProcessing` (struct)
- `Meilisearch.DynamicSearchRuleTarget` (struct)
- `Meilisearch.DynamicSearchRuleUpdateRequest` (struct)
- `Meilisearch.DynamicSearchRules` (struct)
- `Meilisearch.EmbedderStatsView` (struct)
- `Meilisearch.EmbeddingSettings` (struct)
- `Meilisearch.EmbeddingSettings.Pooling` (enum)
- `Meilisearch.EmbeddingSettings.Source` (enum)
- `Meilisearch.ExportIndexSettings` (struct)
- `Meilisearch.FacetSearchResult` (struct)
- `Meilisearch.FacetStats` (struct)
- `Meilisearch.FacetValueHit` (struct)
- `Meilisearch.FacetingSettings` (struct)
- `Meilisearch.FacetingSettings.SortFacetValuesBy` (enum)
- `Meilisearch.Failure` (enum)
- `Meilisearch.Failure.Explanation` (struct)
- `Meilisearch.Failure.Refusal` (struct)
- `Meilisearch.Failure.Refusal.Body` (typealias)
- `Meilisearch.Failure.Refusal.Buffer` (typealias)
- `Meilisearch.Failure.Refusal.Failure` (typealias)
- `Meilisearch.Failure.Refusal.Input` (typealias)
- `Meilisearch.Failure.Refusal.Output` (typealias)
- `Meilisearch.FederatedSearchResult` (struct)
- `Meilisearch.Federation` (struct)
- `Meilisearch.FederationOptions` (struct)
- `Meilisearch.FieldDisplayConfig` (struct)
- `Meilisearch.FieldDistinctConfig` (struct)
- `Meilisearch.FieldFilterableConfig` (struct)
- `Meilisearch.FieldFilterableConfig.SortBy` (enum)
- `Meilisearch.FieldLocalizedConfig` (struct)
- `Meilisearch.FieldPage` (struct)
- `Meilisearch.FieldPage.Results` (struct)
- `Meilisearch.FieldRankingRuleConfig` (struct)
- `Meilisearch.FieldSearchConfig` (struct)
- `Meilisearch.FieldSortableConfig` (struct)
- `Meilisearch.FilterCondition` (struct)
- `Meilisearch.FilterConditionOutcome` (enum)
- `Meilisearch.FilterConditionOutcome.Choice` (enum)
- `Meilisearch.FilterConditionOutcome.MissingConstraintOnField` (struct)
- `Meilisearch.FilterConditionOutcome.MissingConstraintOnField.MissingConstraintOnFieldValue` (struct)
- `Meilisearch.FilterConditionOutcome.NotEnoughFields` (struct)
- `Meilisearch.FilterConditionOutcome.NotEnoughFields.NotEnoughFieldsValue` (struct)
- `Meilisearch.FilterConditionOutcome.UnmetConstraintOnField` (struct)
- `Meilisearch.FilterConditionOutcome.UnmetConstraintOnField.UnmetConstraintOnFieldValue` (struct)
- `Meilisearch.FilterFeatures` (struct)
- `Meilisearch.FilterableAttributesFeatures` (struct)
- `Meilisearch.FilterableAttributesPatterns` (struct)
- `Meilisearch.FilterableAttributesRule` (enum)
- `Meilisearch.ForeignKey` (struct)
- `Meilisearch.FunctionCall` (struct)
- `Meilisearch.FunctionName` (struct)
- `Meilisearch.FunctionObject` (struct)
- `Meilisearch.HealthResponse` (struct)
- `Meilisearch.HealthResponse.Status` (enum)
- `Meilisearch.HybridQuery` (struct)
- `Meilisearch.ImageUrl` (struct)
- `Meilisearch.ImageUrl.Detail` (enum)
- `Meilisearch.ImportData` (struct)
- `Meilisearch.IndexPage` (struct)
- `Meilisearch.IndexPage.Results` (struct)
- `Meilisearch.IndexStats` (struct)
- `Meilisearch.IndexView` (struct)
- `Meilisearch.InlineDynamicSearchRule` (struct)
- `Meilisearch.InputAudio` (struct)
- `Meilisearch.InputAudio.Format` (enum)
- `Meilisearch.KeyPage` (struct)
- `Meilisearch.KeyPage.Results` (struct)
- `Meilisearch.KeyPage.Results.Actions` (enum)
- `Meilisearch.KeyView` (struct)
- `Meilisearch.KeyView.Actions` (enum)
- `Meilisearch.ListFieldsFilter` (struct)
- `Meilisearch.ListRulesFilter` (struct)
- `Meilisearch.LocalizedAttributesRuleView` (struct)
- `Meilisearch.LocalizedAttributesRuleView.Locales` (enum)
- `Meilisearch.MatchBounds` (struct)
- `Meilisearch.McpCapabilities` (struct)
- `Meilisearch.McpClientMeta` (struct)
- `Meilisearch.McpError` (struct)
- `Meilisearch.McpErrorData` (struct)
- `Meilisearch.McpResponse` (struct)
- `Meilisearch.McpResult` (struct)
- `Meilisearch.McpServerMeta` (struct)
- `Meilisearch.McpTextContentOutput` (struct)
- `Meilisearch.McpToolDefinition` (struct)
- `Meilisearch.MergeFacets` (struct)
- `Meilisearch.Message` (enum)
- `Meilisearch.Message.ExportNoIndexForRemote` (struct)
- `Meilisearch.Message.ExportNoIndexForRemote.TypeValue` (enum)
- `Meilisearch.Message.ImportFinishedForRemote` (struct)
- `Meilisearch.Message.ImportFinishedForRemote.TypeValue` (enum)
- `Meilisearch.Message.StatusChangeForRemote` (struct)
- `Meilisearch.Message.StatusChangeForRemote.Status` (enum)
- `Meilisearch.Message.StatusChangeForRemote.TypeValue` (enum)
- `Meilisearch.MinWordSizeTyposSetting` (struct)
- `Meilisearch.Network` (struct)
- `Meilisearch.Origin` (struct)
- `Meilisearch.PaginationSettings` (struct)
- `Meilisearch.ParamsWithMeta` (struct)
- `Meilisearch.Personalize` (struct)
- `Meilisearch.PinAction` (struct)
- `Meilisearch.PredictionContentContent` (enum)
- `Meilisearch.ProgressStepView` (struct)
- `Meilisearch.ProgressView` (struct)
- `Meilisearch.PromptTokensDetails` (struct)
- `Meilisearch.QueryCondition` (struct)
- `Meilisearch.QueryWordsConditionOutcome` (enum)
- `Meilisearch.QueryWordsConditionOutcome.Choice` (enum)
- `Meilisearch.QueryWordsConditionOutcome.Object` (struct)
- `Meilisearch.QueryWordsConditionOutcome.Object.MissingWord` (struct)
- `Meilisearch.RankingRuleView` (enum)
- `Meilisearch.RankingRuleView.Asc` (struct)
- `Meilisearch.RankingRuleView.Choice` (enum)
- `Meilisearch.RankingRuleView.Desc` (struct)
- `Meilisearch.Remote` (struct)
- `Meilisearch.RemoteTask` (struct)
- `Meilisearch.RenderQueryInput` (struct)
- `Meilisearch.RenderQueryInput.Kind` (enum)
- `Meilisearch.RenderQueryTemplate` (struct)
- `Meilisearch.RenderQueryTemplate.Kind` (enum)
- `Meilisearch.RenderResult` (struct)
- `Meilisearch.RequestId` (enum)
- `Meilisearch.ResponseError` (struct)
- `Meilisearch.ResponseError.Code` (enum)
- `Meilisearch.ResponseError.TypeValue` (enum)
- `Meilisearch.ResponseFormat` (enum)
- `Meilisearch.ResponseFormat.JsonObject` (struct)
- `Meilisearch.ResponseFormat.JsonObject.TypeValue` (enum)
- `Meilisearch.ResponseFormat.JsonSchema` (struct)
- `Meilisearch.ResponseFormat.JsonSchema.TypeValue` (enum)
- `Meilisearch.ResponseFormat.Text` (struct)
- `Meilisearch.ResponseFormat.Text.TypeValue` (enum)
- `Meilisearch.ResponseFormatJsonSchema` (struct)
- `Meilisearch.RuleActions` (struct)
- `Meilisearch.RuntimeTogglableFeatures` (struct)
- `Meilisearch.ScaleAction` (struct)
- `Meilisearch.SearchHit` (struct)
- `Meilisearch.SearchMetadata` (struct)
- `Meilisearch.SearchQueryWithIndex` (struct)
- `Meilisearch.SearchQueryWithIndex.Locales` (enum)
- `Meilisearch.SearchQueryWithIndex.MatchingStrategy` (enum)
- `Meilisearch.SearchResult` (struct)
- `Meilisearch.SearchResultWithIndex` (struct)
- `Meilisearch.SearchResults` (struct)
- `Meilisearch.Settings` (struct)
- `Meilisearch.Settings.PrefixSearch` (enum)
- `Meilisearch.Shard` (struct)
- `Meilisearch.SimilarResult` (struct)
- `Meilisearch.Size` (enum)
- `Meilisearch.Stats` (struct)
- `Meilisearch.Stop` (enum)
- `Meilisearch.SubEmbeddingSettings` (struct)
- `Meilisearch.SubEmbeddingSettings.Pooling` (enum)
- `Meilisearch.SubEmbeddingSettings.Source` (enum)
- `Meilisearch.SummarizedTaskView` (struct)
- `Meilisearch.SummarizedTaskView.Status` (enum)
- `Meilisearch.SummarizedTaskView.TypeValue` (enum)
- `Meilisearch.SwapIndexesPayload` (struct)
- `Meilisearch.TaskCompactionSummary` (struct)
- `Meilisearch.TaskCompactionSummary.Status` (enum)
- `Meilisearch.TaskView` (struct)
- `Meilisearch.TaskView.Status` (enum)
- `Meilisearch.TaskView.TypeValue` (enum)
- `Meilisearch.TimeCondition` (struct)
- `Meilisearch.TypoSettings` (struct)
- `Meilisearch.ValuePage` (struct)
- `Meilisearch.VersionResponse` (struct)
- `Meilisearch.WebhookResults` (struct)
- `Meilisearch.WebhookWithMetadataRedactedAuthorization` (struct)
- `Meilisearch.WordPositionSettings` (struct)

## Operations

### `MeilisearchContracts.API.Batches`

- `list(_:)`: `GET /batches`
- `get(batchId:)`: `GET /batches/{batchId}`

### `MeilisearchContracts.API.Batches.Stream`

- `get(_:)`: `GET /batches/stream`

### `MeilisearchContracts.API.Chats`

- `list()`: `GET /chats`
- `get(workspaceUid:)`: `GET /chats/{workspaceUid}`
- `delete(workspaceUid:)`: `DELETE /chats/{workspaceUid}`

### `MeilisearchContracts.API.Chats.Chat.Completions`

- `create(workspaceUid:_:)`: `POST /chats/{workspaceUid}/chat/completions`

### `MeilisearchContracts.API.Chats.Settings`

- `get(workspaceUid:)`: `GET /chats/{workspaceUid}/settings`
- `update(workspaceUid:_:)`: `PATCH /chats/{workspaceUid}/settings`
- `delete(workspaceUid:)`: `DELETE /chats/{workspaceUid}/settings`

### `MeilisearchContracts.API.Dumps`

- `create()`: `POST /dumps`

### `MeilisearchContracts.API.DynamicSearchRules`

- `list(_:)`: `POST /dynamic-search-rules`
- `clear()`: `DELETE /dynamic-search-rules`
- `get(uid:)`: `GET /dynamic-search-rules/{uid}`
- `update(uid:_:)`: `PATCH /dynamic-search-rules/{uid}`
- `delete(uid:)`: `DELETE /dynamic-search-rules/{uid}`

### `MeilisearchContracts.API.DynamicSearchRules.Target`

- `get(uid:)`: `GET /dynamic-search-rules/{uid}/target`

### `MeilisearchContracts.API.ExperimentalFeatures`

- `get()`: `GET /experimental-features`
- `update(_:)`: `PATCH /experimental-features`

### `MeilisearchContracts.API.Export`

- `create(_:)`: `POST /export`

### `MeilisearchContracts.API.Health`

- `get()`: `GET /health`

### `MeilisearchContracts.API.Indexes`

- `list(_:)`: `GET /indexes`
- `create(_:)`: `POST /indexes`
- `get(indexUid:)`: `GET /indexes/{indexUid}`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}`
- `compact(indexUid:)`: `POST /indexes/{indexUid}/compact`
- `facetSearch(indexUid:_:)`: `POST /indexes/{indexUid}/facet-search`
- `fields(indexUid:_:)`: `POST /indexes/{indexUid}/fields`

### `MeilisearchContracts.API.Indexes.Documents`

- `list(indexUid:_:)`: `GET /indexes/{indexUid}/documents`
- `create(indexUid:_:_:)`: `POST /indexes/{indexUid}/documents`
- `update(indexUid:_:_:)`: `PUT /indexes/{indexUid}/documents`
- `deleteAll(indexUid:_:)`: `DELETE /indexes/{indexUid}/documents`
- `get(indexUid:documentId:_:)`: `GET /indexes/{indexUid}/documents/{documentId}`
- `deleteOne(indexUid:documentId:_:)`: `DELETE /indexes/{indexUid}/documents/{documentId}`
- `createNDJSON(indexUid:_:_:)`: `POST /indexes/{indexUid}/documents`
- `createCSV(indexUid:_:_:)`: `POST /indexes/{indexUid}/documents`
- `updateNDJSON(indexUid:_:_:)`: `PUT /indexes/{indexUid}/documents`
- `updateCSV(indexUid:_:_:)`: `PUT /indexes/{indexUid}/documents`

### `MeilisearchContracts.API.Indexes.Documents.Delete`

- `create(indexUid:_:_:)`: `POST /indexes/{indexUid}/documents/delete`

### `MeilisearchContracts.API.Indexes.Documents.DeleteBatch`

- `create(indexUid:_:_:)`: `POST /indexes/{indexUid}/documents/delete-batch`

### `MeilisearchContracts.API.Indexes.Documents.Edit`

- `create(indexUid:_:_:)`: `POST /indexes/{indexUid}/documents/edit`

### `MeilisearchContracts.API.Indexes.Documents.Fetch`

- `create(indexUid:_:)`: `POST /indexes/{indexUid}/documents/fetch`

### `MeilisearchContracts.API.Indexes.Search`

- `get(indexUid:_:)`: `GET /indexes/{indexUid}/search`
- `create(indexUid:_:)`: `POST /indexes/{indexUid}/search`

### `MeilisearchContracts.API.Indexes.Settings`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings`

### `MeilisearchContracts.API.Indexes.Settings.Chat`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/chat`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings/chat`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/chat`

### `MeilisearchContracts.API.Indexes.Settings.Dictionary`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/dictionary`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/dictionary`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/dictionary`

### `MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/displayed-attributes`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/displayed-attributes`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/displayed-attributes`

### `MeilisearchContracts.API.Indexes.Settings.DistinctAttribute`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/distinct-attribute`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/distinct-attribute`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/distinct-attribute`

### `MeilisearchContracts.API.Indexes.Settings.Embedders`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/embedders`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings/embedders`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/embedders`

### `MeilisearchContracts.API.Indexes.Settings.FacetSearch`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/facet-search`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/facet-search`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/facet-search`

### `MeilisearchContracts.API.Indexes.Settings.Faceting`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/faceting`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings/faceting`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/faceting`

### `MeilisearchContracts.API.Indexes.Settings.FilterableAttributes`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/filterable-attributes`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/filterable-attributes`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/filterable-attributes`

### `MeilisearchContracts.API.Indexes.Settings.ForeignKeys`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/foreign-keys`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/foreign-keys`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/foreign-keys`

### `MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/localized-attributes`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/localized-attributes`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/localized-attributes`

### `MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/non-separator-tokens`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/non-separator-tokens`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/non-separator-tokens`

### `MeilisearchContracts.API.Indexes.Settings.Pagination`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/pagination`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings/pagination`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/pagination`

### `MeilisearchContracts.API.Indexes.Settings.PrefixSearch`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/prefix-search`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/prefix-search`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/prefix-search`

### `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/proximity-precision`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/proximity-precision`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/proximity-precision`

### `MeilisearchContracts.API.Indexes.Settings.RankingRules`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/ranking-rules`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/ranking-rules`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/ranking-rules`

### `MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/search-cutoff-ms`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/search-cutoff-ms`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/search-cutoff-ms`

### `MeilisearchContracts.API.Indexes.Settings.SearchableAttributes`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/searchable-attributes`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/searchable-attributes`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/searchable-attributes`

### `MeilisearchContracts.API.Indexes.Settings.SeparatorTokens`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/separator-tokens`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/separator-tokens`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/separator-tokens`

### `MeilisearchContracts.API.Indexes.Settings.SortableAttributes`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/sortable-attributes`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/sortable-attributes`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/sortable-attributes`

### `MeilisearchContracts.API.Indexes.Settings.StopWords`

- `list(indexUid:)`: `GET /indexes/{indexUid}/settings/stop-words`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/stop-words`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/stop-words`

### `MeilisearchContracts.API.Indexes.Settings.Synonyms`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/synonyms`
- `replace(indexUid:_:)`: `PUT /indexes/{indexUid}/settings/synonyms`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/synonyms`

### `MeilisearchContracts.API.Indexes.Settings.TypoTolerance`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/typo-tolerance`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings/typo-tolerance`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/typo-tolerance`

### `MeilisearchContracts.API.Indexes.Settings.WordPosition`

- `get(indexUid:)`: `GET /indexes/{indexUid}/settings/word-position`
- `update(indexUid:_:)`: `PATCH /indexes/{indexUid}/settings/word-position`
- `delete(indexUid:)`: `DELETE /indexes/{indexUid}/settings/word-position`

### `MeilisearchContracts.API.Indexes.Similar`

- `get(indexUid:_:)`: `GET /indexes/{indexUid}/similar`
- `create(indexUid:_:)`: `POST /indexes/{indexUid}/similar`

### `MeilisearchContracts.API.Indexes.Stats`

- `get(indexUid:_:)`: `GET /indexes/{indexUid}/stats`

### `MeilisearchContracts.API.Keys`

- `list(_:)`: `GET /keys`
- `create(_:)`: `POST /keys`
- `get(key:)`: `GET /keys/{key}`
- `update(key:_:)`: `PATCH /keys/{key}`
- `delete(key:)`: `DELETE /keys/{key}`

### `MeilisearchContracts.API.Logs.Stderr`

- `create(_:)`: `POST /logs/stderr`

### `MeilisearchContracts.API.Logs.Stream`

- `create(_:)`: `POST /logs/stream`
- `delete()`: `DELETE /logs/stream`

### `MeilisearchContracts.API.Mcp`

- `create(_:)`: `POST /mcp`

### `MeilisearchContracts.API.Metrics`

- `get()`: `GET /metrics`

### `MeilisearchContracts.API.MultiSearch`

- `create(_:)`: `POST /multi-search`

### `MeilisearchContracts.API.Network`

- `get()`: `GET /network`
- `update(_:)`: `PATCH /network`

### `MeilisearchContracts.API.Network.Control`

- `create(_:)`: `POST /network/control`

### `MeilisearchContracts.API.RenderTemplate`

- `create(_:)`: `POST /render-template`

### `MeilisearchContracts.API.Snapshots`

- `create()`: `POST /snapshots`

### `MeilisearchContracts.API.Stats`

- `get(_:)`: `GET /stats`

### `MeilisearchContracts.API.SwapIndexes`

- `create(_:)`: `POST /swap-indexes`

### `MeilisearchContracts.API.Tasks`

- `list(_:)`: `GET /tasks`
- `delete(_:)`: `DELETE /tasks`
- `get(taskId:)`: `GET /tasks/{taskId}`

### `MeilisearchContracts.API.Tasks.Cancel`

- `create(_:)`: `POST /tasks/cancel`

### `MeilisearchContracts.API.Tasks.Compact`

- `create()`: `POST /tasks/compact`

### `MeilisearchContracts.API.Tasks.Documents`

- `get(taskId:)`: `GET /tasks/{taskId}/documents`

### `MeilisearchContracts.API.Tasks.Stream`

- `get(_:)`: `GET /tasks/stream`

### `MeilisearchContracts.API.Version`

- `get()`: `GET /version`

### `MeilisearchContracts.API.Webhooks`

- `list()`: `GET /webhooks`
- `create(_:)`: `POST /webhooks`
- `get(uuid:)`: `GET /webhooks/{uuid}`
- `update(uuid:_:)`: `PATCH /webhooks/{uuid}`
- `delete(uuid:)`: `DELETE /webhooks/{uuid}`

## Laws

- `Meilisearch.API.Laws.reads(_:)`

## Left out

- `GET /`, which the description does not state.
- Reading `POST /logs/stream` as it arrives: `logs.stream.create` gives its bytes once the server closes the stream, which it does after `logs.stream.delete()`.
- The documents of a task as values: `tasks.documents.get(taskId:)` gives their bytes, which hold the JSON objects one after another, not always on lines of their own.
- Making a client that keeps or renews a key: `Meilisearch.client(at:key:over:)` sends the key it is given.

## Notice

`Tests/Fixtures/openapi.json` is Meilisearch's own description, 147 operations, the file `meilisearch-openapi.json` of its release [v1.60.2](https://github.com/meilisearch/meilisearch/releases/tag/v1.60.2), copied unchanged. It states the MIT License, whose text is in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Meilisearch, which neither makes nor endorses it.

The generated code follows Meilisearch's server where the description differs from it: documents are also sent as NDJSON and CSV (`documents.createNDJSON`, `documents.createCSV`), a chat completion is only streamed, `/tasks/stream` and `/batches/stream` are server-sent events, and the other corrections that `Tests/Fixtures/NOTICE.md` lists. `swift run --traits Generator "Meilisearch Generator" generate --description Tests/Fixtures/openapi.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
