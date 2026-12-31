#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Meilisearch
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MeilisearchContracts.API.Batches.Stream.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Batches.Stream.Get.route) }
            Self.record("MeilisearchContracts.API.Batches.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Batches.List.route) }
            Self.record("MeilisearchContracts.API.Batches.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Batches.Get.route) }
            Self.record("MeilisearchContracts.API.Chats.Chat.Completions.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Chats.Chat.Completions.Create.route) }
            Self.record("MeilisearchContracts.API.Chats.Settings.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Chats.Settings.Get.route) }
            Self.record("MeilisearchContracts.API.Chats.Settings.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Chats.Settings.Update.route) }
            Self.record("MeilisearchContracts.API.Chats.Settings.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Chats.Settings.Delete.route) }
            Self.record("MeilisearchContracts.API.Chats.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Chats.List.route) }
            Self.record("MeilisearchContracts.API.Chats.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Chats.Get.route) }
            Self.record("MeilisearchContracts.API.Chats.Delete.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Chats.Delete.route) }
            Self.record("MeilisearchContracts.API.Dumps.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Dumps.Create.route) }
            Self.record("MeilisearchContracts.API.DynamicSearchRules.Target.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.DynamicSearchRules.Target.Get.route) }
            Self.record("MeilisearchContracts.API.DynamicSearchRules.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.DynamicSearchRules.List.route) }
            Self.record("MeilisearchContracts.API.DynamicSearchRules.Clear.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.DynamicSearchRules.Clear.route) }
            Self.record("MeilisearchContracts.API.DynamicSearchRules.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.DynamicSearchRules.Get.route) }
            Self.record("MeilisearchContracts.API.DynamicSearchRules.Update.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.DynamicSearchRules.Update.route) }
            Self.record("MeilisearchContracts.API.DynamicSearchRules.Delete.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.DynamicSearchRules.Delete.route) }
            Self.record("MeilisearchContracts.API.ExperimentalFeatures.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.ExperimentalFeatures.Get.route) }
            Self.record("MeilisearchContracts.API.ExperimentalFeatures.Update.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.ExperimentalFeatures.Update.route) }
            Self.record("MeilisearchContracts.API.Export.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Export.Create.route) }
            Self.record("MeilisearchContracts.API.Health.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Health.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.Delete.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.Delete.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.Edit.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.Edit.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.Fetch.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.Fetch.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.List.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.List.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.DeleteAll.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.DeleteAll.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.DeleteOne.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.DeleteOne.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.CreateNDJSON.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.CreateNDJSON.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.CreateCSV.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.CreateCSV.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.UpdateNDJSON.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.UpdateNDJSON.route) }
            Self.record("MeilisearchContracts.API.Indexes.Documents.UpdateCSV.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Documents.UpdateCSV.route) }
            Self.record("MeilisearchContracts.API.Indexes.Search.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Search.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Search.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Search.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Chat.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Chat.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Chat.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Chat.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Chat.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Chat.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Dictionary.List.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Dictionary.List.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Dictionary.Replace.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Dictionary.Replace.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Dictionary.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Dictionary.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Get.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Get.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.DistinctAttribute.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Embedders.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Embedders.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MeilisearchContracts.API.Indexes.Settings.Embedders.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Embedders.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Embedders.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Embedders.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.FacetSearch.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.FacetSearch.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.FacetSearch.Replace.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.FacetSearch.Replace.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.FacetSearch.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.FacetSearch.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Faceting.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Faceting.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Faceting.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Faceting.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Faceting.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Faceting.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.ForeignKeys.List.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.ForeignKeys.List.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Replace.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Replace.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.NonSeparatorTokens.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Pagination.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Pagination.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Pagination.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Pagination.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Pagination.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Pagination.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Replace.route", expected: 3) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Get.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Get.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.RankingRules.List.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.RankingRules.List.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.RankingRules.Replace.route", expected: 3) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.RankingRules.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.RankingRules.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.RankingRules.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Get.route", expected: 4) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SearchableAttributes.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SeparatorTokens.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SortableAttributes.List.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SortableAttributes.List.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SortableAttributes.Replace.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SortableAttributes.Replace.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.SortableAttributes.Delete.route", expected: 4) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.SortableAttributes.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.StopWords.List.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.StopWords.List.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.StopWords.Replace.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.StopWords.Replace.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.StopWords.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.StopWords.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Synonyms.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Synonyms.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Synonyms.Replace.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Synonyms.Replace.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Synonyms.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Synonyms.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Update.route", expected: 3) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Update.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Delete.route", expected: 3) {
                Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.TypoTolerance.Delete.route)
            }
            Self.record("MeilisearchContracts.API.Indexes.Settings.WordPosition.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.WordPosition.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.WordPosition.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.WordPosition.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.WordPosition.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.WordPosition.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Update.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Settings.Delete.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Settings.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Similar.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Similar.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Similar.Create.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Similar.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Stats.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Stats.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Indexes.List.route) }
            Self.record("MeilisearchContracts.API.Indexes.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Indexes.Create.route) }
            Self.record("MeilisearchContracts.API.Indexes.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Indexes.Get.route) }
            Self.record("MeilisearchContracts.API.Indexes.Update.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Indexes.Update.route) }
            Self.record("MeilisearchContracts.API.Indexes.Delete.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Indexes.Delete.route) }
            Self.record("MeilisearchContracts.API.Indexes.Compact.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Compact.route) }
            Self.record("MeilisearchContracts.API.Indexes.FacetSearch.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.FacetSearch.route) }
            Self.record("MeilisearchContracts.API.Indexes.Fields.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Indexes.Fields.route) }
            Self.record("MeilisearchContracts.API.Keys.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Keys.List.route) }
            Self.record("MeilisearchContracts.API.Keys.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Keys.Create.route) }
            Self.record("MeilisearchContracts.API.Keys.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Keys.Get.route) }
            Self.record("MeilisearchContracts.API.Keys.Update.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Keys.Update.route) }
            Self.record("MeilisearchContracts.API.Keys.Delete.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Keys.Delete.route) }
            Self.record("MeilisearchContracts.API.Logs.Stderr.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Logs.Stderr.Create.route) }
            Self.record("MeilisearchContracts.API.Logs.Stream.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Logs.Stream.Create.route) }
            Self.record("MeilisearchContracts.API.Logs.Stream.Delete.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Logs.Stream.Delete.route) }
            Self.record("MeilisearchContracts.API.Mcp.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Mcp.Create.route) }
            Self.record("MeilisearchContracts.API.Metrics.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Metrics.Get.route) }
            Self.record("MeilisearchContracts.API.MultiSearch.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.MultiSearch.Create.route) }
            Self.record("MeilisearchContracts.API.Network.Control.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Network.Control.Create.route) }
            Self.record("MeilisearchContracts.API.Network.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Network.Get.route) }
            Self.record("MeilisearchContracts.API.Network.Update.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Network.Update.route) }
            Self.record("MeilisearchContracts.API.RenderTemplate.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.RenderTemplate.Create.route) }
            Self.record("MeilisearchContracts.API.Snapshots.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Snapshots.Create.route) }
            Self.record("MeilisearchContracts.API.Stats.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Stats.Get.route) }
            Self.record("MeilisearchContracts.API.SwapIndexes.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.SwapIndexes.Create.route) }
            Self.record("MeilisearchContracts.API.Tasks.Cancel.Create.route", expected: 9) { Benchmark.consume(MeilisearchContracts.API.Tasks.Cancel.Create.route) }
            Self.record("MeilisearchContracts.API.Tasks.Compact.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Tasks.Compact.Create.route) }
            Self.record("MeilisearchContracts.API.Tasks.Stream.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Tasks.Stream.Get.route) }
            Self.record("MeilisearchContracts.API.Tasks.Documents.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Tasks.Documents.Get.route) }
            Self.record("MeilisearchContracts.API.Tasks.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Tasks.List.route) }
            Self.record("MeilisearchContracts.API.Tasks.Delete.route", expected: 9) { Benchmark.consume(MeilisearchContracts.API.Tasks.Delete.route) }
            Self.record("MeilisearchContracts.API.Tasks.Get.route", expected: 3) { Benchmark.consume(MeilisearchContracts.API.Tasks.Get.route) }
            Self.record("MeilisearchContracts.API.Version.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Version.Get.route) }
            Self.record("MeilisearchContracts.API.Webhooks.List.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Webhooks.List.route) }
            Self.record("MeilisearchContracts.API.Webhooks.Create.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Webhooks.Create.route) }
            Self.record("MeilisearchContracts.API.Webhooks.Get.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Webhooks.Get.route) }
            Self.record("MeilisearchContracts.API.Webhooks.Update.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Webhooks.Update.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("MeilisearchContracts.API.Webhooks.Delete.route", expected: 2) { Benchmark.consume(MeilisearchContracts.API.Webhooks.Delete.route) }
            Self.record("Meilisearch.Joined.Fields.shape", expected: 2) { Benchmark.consume(Meilisearch.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Meilisearch.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Meilisearch.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Meilisearch.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Meilisearch.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Meilisearch.Joined<Swift.Int64> = [1, 2]
                Self.record("Meilisearch.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Meilisearch.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
