# Notice

`openapi.json` in this folder is Meilisearch's description of the API of its server, copied unchanged from the file
`meilisearch-openapi.json` of the newest release of https://github.com/meilisearch/meilisearch. The weekly update (`.github/workflows/update.yml`) copies it again, from the addresses in `source.json`, so the history of the file says when its copy was made.
The description states the MIT License for itself; the text of the repository's MIT licence is in `LICENSE`,
unchanged from `LICENSE-MIT` there; the update stops when that text changes.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the server's own code at commit
`d53dc89c573471dacbc6e4d4d95cdac19b47507e` (release `v1.60.2`), in `crates/meilisearch/src` unless a folder is named.

| Correction | Source |
|---|---|
| A multi-search without `federation` answers with `results`, one for each query | `routes/multi_search.rs` |
| The query of `GET /indexes/{index_uid}/similar` is spelled in camel case | `routes/indexes/similar.rs` |
| `distinct-attribute`, `facet-search` and `search-cutoff-ms` take JSON, not text | `routes/indexes/settings.rs`, `lib.rs` |
| `distinct-attribute`, `search-cutoff-ms` and `localized-attributes` are `null` where unset | `routes/indexes/settings.rs`, `crates/meilisearch-types/src/settings.rs` |
| Documents are also taken as NDJSON and as CSV; `csvDelimiter` is for CSV alone | `routes/indexes/documents.rs` |
| `/export` answers with 200 | `routes/export.rs` |
| `PATCH /network` may answer with 202 and a task | `routes/network/enterprise_edition.rs` |
| `/tasks/stream` and `/batches/stream` send server-sent events, and take the filters of their lists | `routes/tasks.rs`, `routes/batches.rs` |
| A chat completion is only streamed, as chunks that end with `[DONE]` | `routes/chats/chat_completions.rs`, `routes/chats/utils.rs` |
| `/tasks/{task_id}/documents` and `/logs/stream` give bytes | `routes/tasks.rs`, `crates/meilisearch-types/src/document_formats.rs`, `routes/logs.rs` |
| The chat workspaces and their settings have types | `routes/chats/mod.rs` |
| An embedder is its settings, or `null`, with no member `inner` around it | `crates/meilisearch-types/src/settings.rs` |

