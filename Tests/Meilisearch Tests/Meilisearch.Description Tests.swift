import JSON
import Meilisearch
import Testing

@Suite struct `Meilisearch.Description Tests` {}

extension `Meilisearch.Description Tests` {
    private static func reads<Value: JSON.Coded>(_ type: Value.Type, _ example: Swift.String) throws {
        let value = try Value.coder.parse(json: `Meilisearch.API Tests`.json(example))
        let again = try Value.coder.parse(json: Value.coder.json(value))
        #expect(try `Meilisearch.API Tests`.members(Value.coder.json(value)) == `Meilisearch.API Tests`.members(Value.coder.json(again)))
    }

    @Test
    func `the example of GET /batches is read as AllBatches`() throws {
        try Self.reads(
            Meilisearch.AllBatches.self,
            #"""
            {"results": [{"uid": 2, "details": {"stopWords": ["of", "the"]}, "progress": null, "stats": {"totalNbTasks": 1, "status": {"succeeded": 1}, "types": {"settingsUpdate": 1}, "indexUids": {"INDEX_NAME": 1}}, "duration": "PT0.110083S", "startedAt": "2024-12-10T15:49:04.995321Z", "finishedAt": "2024-12-10T15:49:05.105404Z"}], "total": 1, "limit": 20, "from": 1, "next": null}
            """#
        )
    }

    @Test
    func `the example of GET /batches/{batch_id} is read as BatchView`() throws {
        try Self.reads(
            Meilisearch.BatchView.self,
            #"""
            {"uid": 0, "details": {"receivedDocuments": 1, "indexedDocuments": 1}, "progress": null, "stats": {"totalNbTasks": 1, "status": {"succeeded": 1}, "types": {"documentAdditionOrUpdate": 1}, "indexUids": {"INDEX_NAME": 1}}, "duration": "PT0.364788S", "startedAt": "2024-12-10T15:48:49.672141Z", "finishedAt": "2024-12-10T15:48:50.036929Z", "batchStrategy": "batched all enqueued tasks"}
            """#
        )
    }

    @Test
    func `the example of POST /dumps is read as SummarizedTaskView`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 0, "indexUid": null, "status": "enqueued", "type": "dumpCreation", "enqueuedAt": "2021-01-01T09:39:00.000000Z"}
            """#
        )
    }

    @Test
    func `the example of POST /dynamic-search-rules is read as DynamicSearchRules`() throws {
        try Self.reads(
            Meilisearch.DynamicSearchRules.self,
            #"""
            {"results": [{"uid": "black-friday", "description": "Black Friday 2025 rules", "precedence": 10, "active": true, "conditions": {"query": {"isEmpty": true}, "time": {"start": "2025-11-28T00:00:00Z", "end": "2025-11-28T23:59:59Z"}}, "actions": {"pin": [{"indexUid": "products", "id": "123", "position": 1}]}}], "offset": 0, "limit": 20, "total": 1}
            """#
        )
    }

    @Test
    func `the example of DELETE /dynamic-search-rules is read as SummarizedTaskView (2)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": null, "status": "enqueued", "type": "dsrClear", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of GET /dynamic-search-rules/{uid} is read as DynamicSearchRule`() throws {
        try Self.reads(
            Meilisearch.DynamicSearchRule.self,
            #"""
            {"uid": "black-friday", "description": "Black Friday 2025 rules", "precedence": 10, "active": true, "conditions": {"query": {"isEmpty": true}, "time": {"start": "2025-11-28T00:00:00Z", "end": "2025-11-28T23:59:59Z"}}, "actions": {"pin": [{"indexUid": "products", "id": "123", "position": 1}]}}
            """#
        )
    }

    @Test
    func `the example of DELETE /dynamic-search-rules/{uid} is read as SummarizedTaskView (3)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": null, "status": "enqueued", "type": "dsrUpdate", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of GET /dynamic-search-rules/{uid}/target is read as DynamicSearchRuleTarget`() throws {
        try Self.reads(
            Meilisearch.DynamicSearchRuleTarget.self,
            #"""
            {"current": {"description": "Black Friday 2025 rules", "precedence": 10, "active": true, "conditions": {"query": {"isEmpty": true}, "time": {"start": "2025-11-28T00:00:00Z", "end": "2025-11-28T23:59:59Z"}}, "actions": {"pin": [{"indexUid": "products", "id": "123", "position": 1}]}}, "target": {}, "taskUids": [], "needsProcessing": false}
            """#
        )
    }

    @Test
    func `the example of GET /experimental-features is read as RuntimeTogglableFeatures`() throws {
        try Self.reads(
            Meilisearch.RuntimeTogglableFeatures.self,
            #"""
            {"metrics": true, "logsRoute": false, "tasksStreamingRoute": false, "editDocumentsByFunction": false, "containsFilter": false, "dynamicSearchRules": false, "network": false, "getTaskDocumentsRoute": false, "taskQueueCompactionRoute": false, "compositeEmbedders": false, "chatCompletions": false, "multimodal": false, "foreignKeys": false, "legacySearch": false, "mcpRoute": false, "ignoreEmbedderFailure": false}
            """#
        )
    }

    @Test
    func `the example of POST /export is read as SummarizedTaskView (4)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 1, "status": "enqueued", "type": "export", "enqueuedAt": "2021-08-11T09:25:53.000000Z"}
            """#
        )
    }

    @Test
    func `the example of GET /health is read as HealthResponse`() throws {
        try Self.reads(
            Meilisearch.HealthResponse.self,
            #"""
            {"status": "available"}
            """#
        )
    }

    @Test
    func `the example of GET /indexes is read as IndexPage`() throws {
        try Self.reads(
            Meilisearch.IndexPage.self,
            #"""
            {"results": [{"uid": "movies", "primaryKey": "movie_id", "createdAt": "2019-11-20T09:40:33.711324Z", "updatedAt": "2019-11-20T09:40:33.711324Z"}], "limit": 1, "offset": 0, "total": 1}
            """#
        )
    }

    @Test
    func `the example of POST /indexes is read as SummarizedTaskView (5)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": "movies", "status": "enqueued", "type": "indexCreation", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid} is read as IndexView`() throws {
        try Self.reads(
            Meilisearch.IndexView.self,
            #"""
            {"uid": "movies", "primaryKey": "movie_id", "createdAt": "2019-11-20T09:40:33.711324Z", "updatedAt": "2019-11-20T09:40:33.711324Z"}
            """#
        )
    }

    @Test
    func `the example of DELETE /indexes/{index_uid} is read as SummarizedTaskView (6)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 0, "indexUid": "movies", "status": "enqueued", "type": "indexDeletion", "enqueuedAt": "2021-01-01T09:39:00.000000Z"}
            """#
        )
    }

    @Test
    func `the example of PATCH /indexes/{index_uid} is read as SummarizedTaskView (7)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 0, "indexUid": "movies", "status": "enqueued", "type": "indexUpdate", "enqueuedAt": "2021-01-01T09:39:00.000000Z"}
            """#
        )
    }

    @Test
    func `the example of POST /indexes/{index_uid}/compact is read as SummarizedTaskView (8)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": "movies", "status": "enqueued", "type": "indexCompaction", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/documents is read as ValuePage`() throws {
        try Self.reads(
            Meilisearch.ValuePage.self,
            #"""
            {"results": [{"id": 25684, "title": "American Ninja 5", "poster": "https://image.tmdb.org/t/p/w1280/iuAQVI4mvjI83wnirpD8GVNRVuY.jpg", "overview": "When a scientists daughter is kidnapped, American Ninja, attempts to find her, but this time he teams up with a youngster he has trained in the ways of the ninja.", "release_date": 725846400}, {"id": 45881, "title": "The Bridge of San Luis Rey", "poster": "https://image.tmdb.org/t/p/w500/4X7quIcdkc24Cveg5XdpfRqxtYA.jpg", "overview": "The Bridge of San Luis Rey is American author Thornton Wilder's second novel, first published in 1927 to worldwide acclaim. It tells the story of several interrelated people who die in the collapse of an Inca rope-fiber suspension bridge in Peru, and the events that lead up to their being on the bridge.[ A friar who has witnessed the tragic accident then goes about inquiring into the lives of the victims, seeking some sort of cosmic answer to the question of why each had to die. The novel won the Pulitzer Prize in 1928.", "release_date": 1072915200}], "limit": 20, "offset": 0, "total": 2}
            """#
        )
    }

    @Test
    func `the example of PUT /indexes/{index_uid}/documents is read as SummarizedTaskView (9)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": null, "status": "enqueued", "type": "documentAdditionOrUpdate", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of DELETE /indexes/{index_uid}/documents is read as SummarizedTaskView (10)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": null, "status": "enqueued", "type": "documentDeletion", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of POST /indexes/{index_uid}/documents/fetch is read as ValuePage (2)`() throws {
        try Self.reads(
            Meilisearch.ValuePage.self,
            #"""
            {"results": [{"title": "The Travels of Ibn Battuta", "genres": ["Travel", "Adventure"], "language": "English", "rating": 4.5}, {"title": "Pride and Prejudice", "genres": ["Classics", "Fiction", "Romance", "Literature"], "language": "English", "rating": 4}], "offset": 0, "limit": 2, "total": 5}
            """#
        )
    }

    @Test
    func `the example of POST /indexes/{index_uid}/facet-search is read as FacetSearchResult`() throws {
        try Self.reads(
            Meilisearch.FacetSearchResult.self,
            #"""
            {"facetHits": [{"value": "action", "count": 273}, {"value": "animated", "count": 15}], "facetQuery": "ac", "processingTimeMs": 0}
            """#
        )
    }

    @Test
    func `the example of POST /indexes/{index_uid}/fields is read as FieldPage`() throws {
        try Self.reads(
            Meilisearch.FieldPage.self,
            #"""
            {"results": [{"name": "title", "displayed": {"enabled": true}, "searchable": {"enabled": true}, "sortable": {"enabled": true}, "distinct": {"enabled": false}, "rankingRule": {"enabled": false, "order": []}, "filterable": {"enabled": false, "sortBy": "count", "facetSearch": false, "equality": false, "comparison": false}, "localized": {"locales": []}}, {"name": "genre", "displayed": {"enabled": true}, "searchable": {"enabled": false}, "sortable": {"enabled": false}, "distinct": {"enabled": false}, "rankingRule": {"enabled": false, "order": []}, "filterable": {"enabled": true, "sortBy": "alpha", "facetSearch": true, "equality": true, "comparison": false}, "localized": {"locales": []}}], "offset": 0, "limit": 20, "total": 2}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/search is read as SearchResult`() throws {
        try Self.reads(
            Meilisearch.SearchResult.self,
            #"""
            {"hits": [{"id": 2770, "title": "American Pie 2", "poster": "https://image.tmdb.org/t/p/w1280/q4LNgUnRfltxzp3gf1MAGiK5LhV.jpg", "overview": "The whole gang are back and as close as ever. They decide to get even closer by spending the summer together at a beach house. They decide to hold the biggest…", "release_date": 997405200}, {"id": 190859, "title": "American Sniper", "poster": "https://image.tmdb.org/t/p/w1280/svPHnYE7N5NAGO49dBmRhq0vDQ3.jpg", "overview": "U.S. Navy SEAL Chris Kyle takes his sole mission—protect his comrades—to heart and becomes one of the most lethal snipers in American history. His pinpoint accuracy not only saves countless lives but also makes him a prime…", "release_date": 1418256000}], "offset": 0, "limit": 2, "estimatedTotalHits": 976, "processingTimeMs": 35, "query": "american "}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/settings is read as Settings`() throws {
        try Self.reads(
            Meilisearch.Settings.self,
            #"""
            {"displayedAttributes": ["id", "title", "description", "url"], "searchableAttributes": ["title", "description"], "filterableAttributes": ["release_date", "genre"], "sortableAttributes": ["release_date"], "rankingRules": ["words", "typo", "proximity", "attributeRank", "sort", "wordPosition", "exactness"], "stopWords": ["the", "a"], "nonSeparatorTokens": ["@", "#"], "separatorTokens": ["|"], "dictionary": ["J. R. R."], "synonyms": {"phone": ["iPhone"]}, "distinctAttribute": null, "typoTolerance": {"enabled": true, "minWordSizeForTypos": {"oneTypo": 5, "twoTypos": 9}, "disableOnWords": [], "disableOnAttributes": ["title"], "disableOnNumbers": false}, "wordPosition": {"enabled": true}, "faceting": {"maxValuesPerFacet": 100, "sortFacetValuesBy": {"genre": "count"}}, "pagination": {"maxTotalHits": 1000}, "proximityPrecision": "byWord", "embedders": {"default": {"source": "openAi", "model": "text-embedding-3-small", "documentTemplate": "{{doc.title}}: {{doc.overview}}"}}, "searchCutoffMs": null, "localizedAttributes": [{"locales": ["jpn"], "attributePatterns": ["*_ja"]}], "facetSearch": true, "prefixSearch": "indexingTime", "chat": {"description": "A comprehensive movie database", "documentTemplateMaxBytes": 400, "searchParameters": {"limit": 20}}}
            """#
        )
    }

    @Test
    func `the example of DELETE /indexes/{index_uid}/settings is read as SummarizedTaskView (11)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": "movies", "status": "enqueued", "type": "settingsUpdate", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/settings/chat is read as ChatSettings`() throws {
        try Self.reads(
            Meilisearch.ChatSettings.self,
            #"""
            {}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/settings/faceting is read as FacetingSettings`() throws {
        try Self.reads(
            Meilisearch.FacetingSettings.self,
            #"""
            {}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/settings/pagination is read as PaginationSettings`() throws {
        try Self.reads(
            Meilisearch.PaginationSettings.self,
            #"""
            {}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/settings/typo-tolerance is read as TypoSettings`() throws {
        try Self.reads(
            Meilisearch.TypoSettings.self,
            #"""
            {}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/settings/word-position is read as WordPositionSettings`() throws {
        try Self.reads(
            Meilisearch.WordPositionSettings.self,
            #"""
            {}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/similar is read as SimilarResult`() throws {
        try Self.reads(
            Meilisearch.SimilarResult.self,
            #"""
            {"hits": [{"id": 2770, "title": "American Pie 2", "poster": "https://image.tmdb.org/t/p/w1280/q4LNgUnRfltxzp3gf1MAGiK5LhV.jpg", "overview": "The whole gang are back and as close as ever. They decide to get even closer by spending the summer together at a beach house. They decide to hold the biggest…", "release_date": 997405200}, {"id": 190859, "title": "American Sniper", "poster": "https://image.tmdb.org/t/p/w1280/svPHnYE7N5NAGO49dBmRhq0vDQ3.jpg", "overview": "U.S. Navy SEAL Chris Kyle takes his sole mission—protect his comrades—to heart and becomes one of the most lethal snipers in American history. His pinpoint accuracy not only saves countless lives but also makes him a prime…", "release_date": 1418256000}], "id": "143", "offset": 0, "limit": 2, "estimatedTotalHits": 976, "processingTimeMs": 35}
            """#
        )
    }

    @Test
    func `the example of GET /indexes/{index_uid}/stats is read as IndexStats`() throws {
        try Self.reads(
            Meilisearch.IndexStats.self,
            #"""
            {"numberOfDocuments": 10, "indexSize": 1572864, "usedIndexSize": 524288, "rawDocumentDbSize": 10, "avgDocumentSize": 10, "numberOfEmbeddings": 10, "numberOfEmbeddedDocuments": 10, "isIndexing": true, "fieldDistribution": {"genre": 10, "author": 9}}
            """#
        )
    }

    @Test
    func `the example of GET /keys is read as KeyPage`() throws {
        try Self.reads(
            Meilisearch.KeyPage.self,
            #"""
            {"results": [{"uid": "01b4bc42-eb33-4041-b481-254d00cce834", "key": "d0552b41536279a0ad88bd595327b96f01176a60c2243e906c52ac02375f9bc4", "name": "An API Key", "description": null, "actions": ["documents.add"], "indexes": ["movies"], "expiresAt": "2022-11-12T10:00:00Z", "createdAt": "2021-11-12T10:00:00Z", "updatedAt": "2021-11-12T10:00:00Z"}], "limit": 20, "offset": 0, "total": 1}
            """#
        )
    }

    @Test
    func `the example of POST /keys is read as KeyView`() throws {
        try Self.reads(
            Meilisearch.KeyView.self,
            #"""
            {"uid": "01b4bc42-eb33-4041-b481-254d00cce834", "key": "d0552b41536279a0ad88bd595327b96f01176a60c2243e906c52ac02375f9bc4", "name": "Indexing Products API key", "description": null, "actions": ["documents.add"], "indexes": ["products"], "expiresAt": "2021-11-13T00:00:00Z", "createdAt": "2021-11-12T10:00:00Z", "updatedAt": "2021-11-12T10:00:00Z"}
            """#
        )
    }

    @Test
    func `the example of GET /keys/{key} is read as KeyView (2)`() throws {
        try Self.reads(
            Meilisearch.KeyView.self,
            #"""
            {"uid": "01b4bc42-eb33-4041-b481-254d00cce834", "key": "d0552b41536279a0ad88bd595327b96f01176a60c2243e906c52ac02375f9bc4", "name": "An API Key", "description": null, "actions": ["documents.add"], "indexes": ["movies"], "expiresAt": "2022-11-12T10:00:00Z", "createdAt": "2021-11-12T10:00:00Z", "updatedAt": "2021-11-12T10:00:00Z"}
            """#
        )
    }

    @Test
    func `the example of POST /mcp is read as McpResponse`() throws {
        try Self.reads(
            Meilisearch.McpResponse.self,
            #"""
            {"jsonrpc": "2.0", "id": 42, "result": {"resultType": "complete", "supportedVersions": ["2026-07-28"], "capabilities": {"tools": {}}, "_meta": {"io.modelcontextprotocol/serverInfo": {"name": "Meilisearch", "version": "1.52.0"}}, "instructions": "This is a Meilisearch instance that is capable of returning documents based on a search query.", "ttlMs": 3600000, "cacheScope": "public"}}
            """#
        )
    }

    @Test
    func `the example of POST /multi-search is read as FederatedSearchResult`() throws {
        try Self.reads(
            Meilisearch.FederatedSearchResult.self,
            #"""
            {"hits": [{"id": 42, "title": "Batman returns", "overview": "The overview of batman returns", "_federation": {"indexUid": "movies", "queriesPosition": 0}}, {"comicsId": "batman-killing-joke", "description": "This comic is really awesome", "title": "Batman: the killing joke", "_federation": {"indexUid": "comics", "queriesPosition": 1}}], "processingTimeMs": 0, "limit": 20, "offset": 0, "estimatedTotalHits": 2, "semanticHitCount": 0}
            """#
        )
    }

    @Test
    func `the example of GET /network is read as Network`() throws {
        try Self.reads(
            Meilisearch.Network.self,
            #"""
            {"self": "ms-0", "remotes": {"ms-0": {"url": "http://localhost:7700", "searchApiKey": null, "writeApiKey": null}, "ms-1": {"url": "http://localhost:7701", "searchApiKey": "foo", "writeApiKey": "bar"}, "ms-2": {"url": "http://localhost:7702", "searchApiKey": "bar", "writeApiKey": "foo"}}}
            """#
        )
    }

    @Test
    func `the example of POST /render-template is read as RenderResult`() throws {
        try Self.reads(
            Meilisearch.RenderResult.self,
            #"""
            {"template": "{{ doc.breed }} called {{ doc.name }}", "rendered": "A Jack Russell called Iko"}
            """#
        )
    }

    @Test
    func `the example of POST /snapshots is read as SummarizedTaskView (12)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 0, "indexUid": null, "status": "enqueued", "type": "snapshotCreation", "enqueuedAt": "2021-01-01T09:39:00.000000Z"}
            """#
        )
    }

    @Test
    func `the example of GET /stats is read as Stats`() throws {
        try Self.reads(
            Meilisearch.Stats.self,
            #"""
            {"databaseSize": 567, "usedDatabaseSize": 456, "lastUpdate": "2019-11-20T09:40:33.711324Z", "indexes": {"movies": {"numberOfDocuments": 10, "indexSize": 1572864, "usedIndexSize": 524288, "rawDocumentDbSize": 100, "maxDocumentSize": 16, "avgDocumentSize": 10, "isIndexing": true, "fieldDistribution": {"genre": 10, "author": 9}}}}
            """#
        )
    }

    @Test
    func `the example of POST /swap-indexes is read as SummarizedTaskView (13)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 3, "indexUid": null, "status": "enqueued", "type": "indexSwap", "enqueuedAt": "2021-08-12T10:00:00.000000Z"}
            """#
        )
    }

    @Test
    func `the example of GET /tasks is read as AllTasks`() throws {
        try Self.reads(
            Meilisearch.AllTasks.self,
            #"""
            {"results": [{"uid": 144, "indexUid": "mieli", "status": "succeeded", "type": "indexCreation", "canceledBy": null, "details": null, "error": null, "duration": "PT0.009330S", "enqueuedAt": "2024-08-08T09:01:13.348471Z", "startedAt": "2024-08-08T09:01:13.349442Z", "finishedAt": "2024-08-08T09:01:13.358772Z"}], "total": 1, "limit": 1, "from": 144, "next": null}
            """#
        )
    }

    @Test
    func `the example of DELETE /tasks is read as SummarizedTaskView (14)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": null, "status": "enqueued", "type": "taskDeletion", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of POST /tasks/cancel is read as SummarizedTaskView (15)`() throws {
        try Self.reads(
            Meilisearch.SummarizedTaskView.self,
            #"""
            {"taskUid": 147, "indexUid": null, "status": "enqueued", "type": "taskCancelation", "enqueuedAt": "2024-08-08T17:05:55.791772Z"}
            """#
        )
    }

    @Test
    func `the example of POST /tasks/compact is read as TaskCompactionSummary`() throws {
        try Self.reads(
            Meilisearch.TaskCompactionSummary.self,
            #"""
            {"preSize": "456 kiB", "postSize": "123 kiB", "status": "succeeded", "actionRequired": "you must restart your instance"}
            """#
        )
    }

    @Test
    func `the example of GET /tasks/{task_id} is read as TaskView`() throws {
        try Self.reads(
            Meilisearch.TaskView.self,
            #"""
            {"uid": 1, "indexUid": "movies", "status": "succeeded", "type": "indexCreation", "canceledBy": null, "details": null, "error": null, "duration": "PT1S", "enqueuedAt": "2021-01-01T09:39:00.000000Z", "startedAt": "2021-01-01T09:39:01.000000Z", "finishedAt": "2021-01-01T09:39:02.000000Z"}
            """#
        )
    }

    @Test
    func `the example of GET /version is read as VersionResponse`() throws {
        try Self.reads(
            Meilisearch.VersionResponse.self,
            #"""
            {"commitSha": "b46889b5f0f2f8b91438a08a358ba8f05fc09fc1", "commitDate": "2021-07-08", "pkgVersion": "0.23.0"}
            """#
        )
    }

    @Test
    func `the example of GET /webhooks is read as WebhookResults`() throws {
        try Self.reads(
            Meilisearch.WebhookResults.self,
            #"""
            {"results": [{"uuid": "550e8400-e29b-41d4-a716-446655440000", "url": "https://your.site/on-tasks-completed", "headers": {"Authorization": "Bearer a-secret-token"}, "isEditable": true}, {"uuid": "550e8400-e29b-41d4-a716-446655440001", "url": "https://another.site/on-tasks-completed", "isEditable": true}]}
            """#
        )
    }

    @Test
    func `the example of POST /webhooks is read as WebhookWithMetadataRedactedAuthorization`() throws {
        try Self.reads(
            Meilisearch.WebhookWithMetadataRedactedAuthorization.self,
            #"""
            {"uuid": "550e8400-e29b-41d4-a716-446655440000", "url": "https://your.site/on-tasks-completed", "headers": {"Authorization": "Bearer a-secret-token"}, "isEditable": true}
            """#
        )
    }

    @Test
    func `the example of GET /webhooks/{uuid} is read as WebhookWithMetadataRedactedAuthorization (2)`() throws {
        try Self.reads(
            Meilisearch.WebhookWithMetadataRedactedAuthorization.self,
            #"""
            {"uuid": "550e8400-e29b-41d4-a716-446655440000", "url": "https://your.site/on-tasks-completed", "headers": {"Authorization": "Bearer a-secret"}, "isEditable": true}
            """#
        )
    }

    @Test
    func `the example of PATCH /indexes/{index_uid}/settings/chat is read as ChatSettings (2)`() throws {
        try Self.reads(
            Meilisearch.ChatSettings.self,
            #"""
            {"description": "A movie database", "documentTemplate": "{{doc.title}}"}
            """#
        )
    }

    @Test
    func `the example of PATCH /indexes/{index_uid}/settings/faceting is read as FacetingSettings (2)`() throws {
        try Self.reads(
            Meilisearch.FacetingSettings.self,
            #"""
            {"maxValuesPerFacet": 200, "sortFacetValuesBy": {"*": "alpha"}}
            """#
        )
    }

    @Test
    func `the example of PATCH /indexes/{index_uid}/settings/pagination is read as PaginationSettings (2)`() throws {
        try Self.reads(
            Meilisearch.PaginationSettings.self,
            #"""
            {"maxTotalHits": 2000}
            """#
        )
    }

    @Test
    func `the example of PATCH /indexes/{index_uid}/settings/typo-tolerance is read as TypoSettings (2)`() throws {
        try Self.reads(
            Meilisearch.TypoSettings.self,
            #"""
            {"enabled": true, "minWordSizeForTypos": {"oneTypo": 5, "twoTypos": 9}, "disableOnWords": ["Star"], "disableOnAttributes": ["title"]}
            """#
        )
    }

    @Test
    func `the example of PATCH /indexes/{index_uid}/settings/word-position is read as WordPositionSettings (2)`() throws {
        try Self.reads(
            Meilisearch.WordPositionSettings.self,
            #"""
            {"enabled": true}
            """#
        )
    }
}
