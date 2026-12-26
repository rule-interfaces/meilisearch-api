# meilisearch-api

An unofficial interface for the Meilisearch API. Not affiliated with Meilisearch.

The Meilisearch API in Swift, generated from Meilisearch's own OpenAPI description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/meilisearch-api", branch: "main")`
- `.product(name: "Meilisearch", package: "meilisearch-api")`
- `.product(name: "Meilisearch HTTP Client", package: "meilisearch-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Meilisearch Test Support", package: "meilisearch-api")`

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

## Operations

### `MeilisearchContracts.API.Batches`

- `list(_:)`: `GET /`
- `get(batchId:)`: `GET /`

### `MeilisearchContracts.API.Batches.Stream`

- `get(_:)`: `GET /`

### `MeilisearchContracts.API.Chats`

- `list()`: `GET /`
- `get(workspaceUid:)`: `GET /`
- `delete(workspaceUid:)`: `DELETE /`

### `MeilisearchContracts.API.Chats.Chat.Completions`

- `create(workspaceUid:_:)`: `POST /`

### `MeilisearchContracts.API.Chats.Settings`

- `get(workspaceUid:)`: `GET /`
- `update(workspaceUid:_:)`: `PATCH /`
- `delete(workspaceUid:)`: `DELETE /`

### `MeilisearchContracts.API.Dumps`

- `create()`: `POST /`

### `MeilisearchContracts.API.DynamicSearchRules`

- `list(_:)`: `POST /`
- `clear()`: `DELETE /`
- `get(uid:)`: `GET /`
- `update(uid:_:)`: `PATCH /`
- `delete(uid:)`: `DELETE /`

### `MeilisearchContracts.API.DynamicSearchRules.Target`

- `get(uid:)`: `GET /`

### `MeilisearchContracts.API.ExperimentalFeatures`

- `get()`: `GET /`
- `update(_:)`: `PATCH /`

### `MeilisearchContracts.API.Export`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Health`

- `get()`: `GET /`

### `MeilisearchContracts.API.Indexes`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`
- `compact(indexUid:)`: `POST /`
- `facetSearch(indexUid:_:)`: `POST /`
- `fields(indexUid:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Documents`

- `list(indexUid:_:)`: `GET /`
- `create(indexUid:_:_:)`: `POST /`
- `update(indexUid:_:_:)`: `PUT /`
- `deleteAll(indexUid:_:)`: `DELETE /`
- `get(indexUid:documentId:_:)`: `GET /`
- `deleteOne(indexUid:documentId:_:)`: `DELETE /`
- `createNDJSON(indexUid:_:_:)`: `POST /`
- `updateNDJSON(indexUid:_:_:)`: `PUT /`
- `createCSV(indexUid:_:_:)`: `POST /`
- `updateCSV(indexUid:_:_:)`: `PUT /`

### `MeilisearchContracts.API.Indexes.Documents.Delete`

- `create(indexUid:_:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Documents.DeleteBatch`

- `create(indexUid:_:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Documents.Edit`

- `create(indexUid:_:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Documents.Fetch`

- `create(indexUid:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Search`

- `get(indexUid:_:)`: `GET /`
- `create(indexUid:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Settings`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.Chat`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.Dictionary`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.DistinctAttribute`

- `get(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.Embedders`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.FacetSearch`

- `get(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.Faceting`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.FilterableAttributes`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.ForeignKeys`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.Pagination`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.PrefixSearch`

- `get(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.ProximityPrecision`

- `get(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.RankingRules`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs`

- `get(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.SearchableAttributes`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.SeparatorTokens`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.SortableAttributes`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.StopWords`

- `list(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.Synonyms`

- `get(indexUid:)`: `GET /`
- `replace(indexUid:_:)`: `PUT /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.TypoTolerance`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Settings.WordPosition`

- `get(indexUid:)`: `GET /`
- `update(indexUid:_:)`: `PATCH /`
- `delete(indexUid:)`: `DELETE /`

### `MeilisearchContracts.API.Indexes.Similar`

- `get(indexUid:_:)`: `GET /`
- `create(indexUid:_:)`: `POST /`

### `MeilisearchContracts.API.Indexes.Stats`

- `get(indexUid:_:)`: `GET /`

### `MeilisearchContracts.API.Keys`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(key:)`: `GET /`
- `update(key:_:)`: `PATCH /`
- `delete(key:)`: `DELETE /`

### `MeilisearchContracts.API.Logs.Stderr`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Logs.Stream`

- `create(_:)`: `POST /`
- `delete()`: `DELETE /`

### `MeilisearchContracts.API.Mcp`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Metrics`

- `get()`: `GET /`

### `MeilisearchContracts.API.MultiSearch`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Network`

- `get()`: `GET /`
- `update(_:)`: `PATCH /`

### `MeilisearchContracts.API.Network.Control`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.RenderTemplate`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Snapshots`

- `create()`: `POST /`

### `MeilisearchContracts.API.Stats`

- `get(_:)`: `GET /`

### `MeilisearchContracts.API.SwapIndexes`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Tasks`

- `list(_:)`: `GET /`
- `delete(_:)`: `DELETE /`
- `get(taskId:)`: `GET /`

### `MeilisearchContracts.API.Tasks.Cancel`

- `create(_:)`: `POST /`

### `MeilisearchContracts.API.Tasks.Compact`

- `create()`: `POST /`

### `MeilisearchContracts.API.Tasks.Documents`

- `get(taskId:)`: `GET /`

### `MeilisearchContracts.API.Tasks.Stream`

- `get(_:)`: `GET /`

### `MeilisearchContracts.API.Version`

- `get()`: `GET /`

### `MeilisearchContracts.API.Webhooks`

- `list()`: `GET /`
- `create(_:)`: `POST /`
- `get(uuid:)`: `GET /`
- `update(uuid:_:)`: `PATCH /`
- `delete(uuid:)`: `DELETE /`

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
