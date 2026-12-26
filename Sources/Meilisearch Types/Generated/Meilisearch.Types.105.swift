public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Meilisearch.ResponseError.Code
        public var type: Meilisearch.ResponseError.TypeValue
        public var link: String

        public init(message: String, code: Meilisearch.ResponseError.Code, type: Meilisearch.ResponseError.TypeValue, link: String) {
            self.message = message
            self.code = code
            self.type = type
            self.link = link
        }
    }
}

extension Meilisearch.ResponseError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_key_already_exists": .apiKeyAlreadyExists
            case "api_key_not_found": .apiKeyNotFound
            case "index_scoped_api_key_with_global_action": .indexScopedApiKeyWithGlobalAction
            case "bad_parameter": .badParameter
            case "bad_request": .badRequest
            case "database_size_limit_reached": .databaseSizeLimitReached
            case "document_not_found": .documentNotFound
            case "dump_already_processing": .dumpAlreadyProcessing
            case "dump_not_found": .dumpNotFound
            case "dump_process_failed": .dumpProcessFailed
            case "duplicate_index_found": .duplicateIndexFound
            case "immutable_api_key_actions": .immutableApiKeyActions
            case "immutable_api_key_created_at": .immutableApiKeyCreatedAt
            case "immutable_api_key_expires_at": .immutableApiKeyExpiresAt
            case "immutable_api_key_indexes": .immutableApiKeyIndexes
            case "immutable_api_key_key": .immutableApiKeyKey
            case "immutable_api_key_uid": .immutableApiKeyUid
            case "immutable_api_key_updated_at": .immutableApiKeyUpdatedAt
            case "immutable_index_created_at": .immutableIndexCreatedAt
            case "immutable_index_updated_at": .immutableIndexUpdatedAt
            case "import_task_already_received": .importTaskAlreadyReceived
            case "import_task_unknown_remote": .importTaskUnknownRemote
            case "receive_import_finished_unknown_remote": .receiveImportFinishedUnknownRemote
            case "import_task_without_network_task": .importTaskWithoutNetworkTask
            case "index_already_exists": .indexAlreadyExists
            case "index_creation_failed": .indexCreationFailed
            case "index_not_found": .indexNotFound
            case "index_primary_key_already_exists": .indexPrimaryKeyAlreadyExists
            case "index_primary_key_multiple_candidates_found": .indexPrimaryKeyMultipleCandidatesFound
            case "index_primary_key_no_candidate_found": .indexPrimaryKeyNoCandidateFound
            case "internal": .`internal`
            case "invalid_api_key": .invalidApiKey
            case "invalid_api_key_actions": .invalidApiKeyActions
            case "invalid_api_key_description": .invalidApiKeyDescription
            case "invalid_api_key_expires_at": .invalidApiKeyExpiresAt
            case "invalid_api_key_indexes": .invalidApiKeyIndexes
            case "invalid_api_key_limit": .invalidApiKeyLimit
            case "invalid_api_key_name": .invalidApiKeyName
            case "invalid_api_key_offset": .invalidApiKeyOffset
            case "invalid_api_key_uid": .invalidApiKeyUid
            case "invalid_content_type": .invalidContentType
            case "invalid_document_csv_delimiter": .invalidDocumentCsvDelimiter
            case "invalid_document_fields": .invalidDocumentFields
            case "invalid_document_retrieve_vectors": .invalidDocumentRetrieveVectors
            case "missing_document_filter": .missingDocumentFilter
            case "missing_document_edition_function": .missingDocumentEditionFunction
            case "inconsistent_document_change_headers": .inconsistentDocumentChangeHeaders
            case "invalid_document_filter": .invalidDocumentFilter
            case "invalid_document_sort": .invalidDocumentSort
            case "invalid_document_use_network": .invalidDocumentUseNetwork
            case "invalid_document_retrieve": .invalidDocumentRetrieve
            case "invalid_document_geo_field": .invalidDocumentGeoField
            case "unsupported_setting_for_legacy_indexer": .unsupportedSettingForLegacyIndexer
            case "invalid_document_geojson_field": .invalidDocumentGeojsonField
            case "invalid_header_value": .invalidHeaderValue
            case "invalid_vector_dimensions": .invalidVectorDimensions
            case "invalid_vectors_type": .invalidVectorsType
            case "invalid_document_id": .invalidDocumentId
            case "invalid_document_ids": .invalidDocumentIds
            case "invalid_document_limit": .invalidDocumentLimit
            case "invalid_document_offset": .invalidDocumentOffset
            case "invalid_search_embedder": .invalidSearchEmbedder
            case "invalid_similar_embedder": .invalidSimilarEmbedder
            case "invalid_search_hybrid_query": .invalidSearchHybridQuery
            case "invalid_index_limit": .invalidIndexLimit
            case "invalid_index_offset": .invalidIndexOffset
            case "invalid_index_primary_key": .invalidIndexPrimaryKey
            case "invalid_index_custom_metadata": .invalidIndexCustomMetadata
            case "invalid_skip_creation": .invalidSkipCreation
            case "invalid_index_uid": .invalidIndexUid
            case "invalid_multi_search_facets": .invalidMultiSearchFacets
            case "invalid_multi_search_facets_by_index": .invalidMultiSearchFacetsByIndex
            case "invalid_multi_search_facet_order": .invalidMultiSearchFacetOrder
            case "invalid_multi_search_query_personalization": .invalidMultiSearchQueryPersonalization
            case "invalid_multi_search_query_show_performance_details": .invalidMultiSearchQueryShowPerformanceDetails
            case "invalid_multi_search_federated": .invalidMultiSearchFederated
            case "invalid_multi_search_federation_options": .invalidMultiSearchFederationOptions
            case "invalid_multi_search_max_values_per_facet": .invalidMultiSearchMaxValuesPerFacet
            case "invalid_multi_search_merge_facets": .invalidMultiSearchMergeFacets
            case "invalid_multi_search_query_facets": .invalidMultiSearchQueryFacets
            case "invalid_multi_search_distinct": .invalidMultiSearchDistinct
            case "invalid_multi_search_query_pagination": .invalidMultiSearchQueryPagination
            case "invalid_multi_search_query_ranking_rules": .invalidMultiSearchQueryRankingRules
            case "invalid_multi_search_query_position": .invalidMultiSearchQueryPosition
            case "invalid_multi_search_remote": .invalidMultiSearchRemote
            case "invalid_multi_search_weight": .invalidMultiSearchWeight
            case "invalid_network_leader": .invalidNetworkLeader
            case "invalid_network_remotes": .invalidNetworkRemotes
            case "invalid_network_shards": .invalidNetworkShards
            case "invalid_network_self": .invalidNetworkSelf
            case "invalid_network_search_api_key": .invalidNetworkSearchApiKey
            case "invalid_network_write_api_key": .invalidNetworkWriteApiKey
            case "invalid_network_url": .invalidNetworkUrl
            case "invalid_search_attributes_to_search_on": .invalidSearchAttributesToSearchOn
            case "invalid_search_attributes_to_crop": .invalidSearchAttributesToCrop
            case "invalid_search_attributes_to_highlight": .invalidSearchAttributesToHighlight
            case "invalid_similar_attributes_to_retrieve": .invalidSimilarAttributesToRetrieve
            case "invalid_similar_retrieve_vectors": .invalidSimilarRetrieveVectors
            case "invalid_search_attributes_to_retrieve": .invalidSearchAttributesToRetrieve
            case "invalid_search_ranking_score_threshold": .invalidSearchRankingScoreThreshold
            case "invalid_similar_ranking_score_threshold": .invalidSimilarRankingScoreThreshold
            case "invalid_search_retrieve_vectors": .invalidSearchRetrieveVectors
            case "invalid_search_crop_length": .invalidSearchCropLength
            case "invalid_search_crop_marker": .invalidSearchCropMarker
            case "invalid_search_facets": .invalidSearchFacets
            case "invalid_search_semantic_ratio": .invalidSearchSemanticRatio
            case "invalid_search_locales": .invalidSearchLocales
            case "invalid_facet_search_exhaustive_facet_count": .invalidFacetSearchExhaustiveFacetCount
            case "invalid_facet_search_facet_name": .invalidFacetSearchFacetName
            case "invalid_similar_id": .invalidSimilarId
            case "invalid_search_filter": .invalidSearchFilter
            case "invalid_similar_filter": .invalidSimilarFilter
            case "invalid_search_highlight_post_tag": .invalidSearchHighlightPostTag
            case "invalid_search_highlight_pre_tag": .invalidSearchHighlightPreTag
            case "invalid_search_hits_per_page": .invalidSearchHitsPerPage
            case "invalid_similar_limit": .invalidSimilarLimit
            case "invalid_search_limit": .invalidSearchLimit
            case "invalid_search_matching_strategy": .invalidSearchMatchingStrategy
            case "invalid_similar_offset": .invalidSimilarOffset
            case "invalid_search_offset": .invalidSearchOffset
            case "invalid_search_page": .invalidSearchPage
            case "invalid_search_q": .invalidSearchQ
            case "invalid_facet_search_query": .invalidFacetSearchQuery
            case "invalid_facet_search_name": .invalidFacetSearchName
            case "facet_search_disabled": .facetSearchDisabled
            case "invalid_search_vector": .invalidSearchVector
            case "invalid_search_media": .invalidSearchMedia
            case "invalid_search_show_matches_position": .invalidSearchShowMatchesPosition
            case "invalid_search_show_ranking_score": .invalidSearchShowRankingScore
            case "invalid_similar_show_ranking_score": .invalidSimilarShowRankingScore
            case "invalid_search_show_ranking_score_details": .invalidSearchShowRankingScoreDetails
            case "invalid_search_show_performance_details": .invalidSearchShowPerformanceDetails
            case "invalid_search_use_network": .invalidSearchUseNetwork
            case "invalid_similar_show_ranking_score_details": .invalidSimilarShowRankingScoreDetails
            case "invalid_similar_show_performance_details": .invalidSimilarShowPerformanceDetails
            case "invalid_search_sort": .invalidSearchSort
            case "invalid_search_distinct": .invalidSearchDistinct
            case "invalid_search_personalize": .invalidSearchPersonalize
            case "invalid_search_personalize_user_context": .invalidSearchPersonalizeUserContext
            case "invalid_search_media_and_vector": .invalidSearchMediaAndVector
            case "invalid_settings_displayed_attributes": .invalidSettingsDisplayedAttributes
            case "invalid_settings_distinct_attribute": .invalidSettingsDistinctAttribute
            case "invalid_settings_proximity_precision": .invalidSettingsProximityPrecision
            case "invalid_settings_facet_search": .invalidSettingsFacetSearch
            case "invalid_settings_prefix_search": .invalidSettingsPrefixSearch
            case "invalid_settings_faceting": .invalidSettingsFaceting
            case "invalid_settings_filterable_attributes": .invalidSettingsFilterableAttributes
            case "invalid_settings_foreign_keys": .invalidSettingsForeignKeys
            case "invalid_settings_pagination": .invalidSettingsPagination
            case "invalid_settings_search_cutoff_ms": .invalidSettingsSearchCutoffMs
            case "invalid_settings_embedders": .invalidSettingsEmbedders
            case "invalid_settings_ranking_rules": .invalidSettingsRankingRules
            case "invalid_settings_searchable_attributes": .invalidSettingsSearchableAttributes
            case "invalid_settings_sortable_attributes": .invalidSettingsSortableAttributes
            case "invalid_settings_stop_words": .invalidSettingsStopWords
            case "invalid_settings_non_separator_tokens": .invalidSettingsNonSeparatorTokens
            case "invalid_settings_separator_tokens": .invalidSettingsSeparatorTokens
            case "invalid_settings_dictionary": .invalidSettingsDictionary
            case "invalid_settings_synonyms": .invalidSettingsSynonyms
            case "invalid_settings_typo_tolerance": .invalidSettingsTypoTolerance
            case "invalid_settings_word_position": .invalidSettingsWordPosition
            case "invalid_settings_localized_attributes": .invalidSettingsLocalizedAttributes
            case "invalid_state": .invalidState
            case "invalid_stats_show_internal_database_sizes": .invalidStatsShowInternalDatabaseSizes
            case "invalid_stats_size_format": .invalidStatsSizeFormat
            case "invalid_store_file": .invalidStoreFile
            case "invalid_swap_duplicate_index_found": .invalidSwapDuplicateIndexFound
            case "invalid_swap_indexes": .invalidSwapIndexes
            case "invalid_swap_rename": .invalidSwapRename
            case "invalid_task_after_enqueued_at": .invalidTaskAfterEnqueuedAt
            case "invalid_task_after_finished_at": .invalidTaskAfterFinishedAt
            case "invalid_task_after_started_at": .invalidTaskAfterStartedAt
            case "invalid_task_before_enqueued_at": .invalidTaskBeforeEnqueuedAt
            case "invalid_task_before_finished_at": .invalidTaskBeforeFinishedAt
            case "invalid_task_before_started_at": .invalidTaskBeforeStartedAt
            case "invalid_task_canceled_by": .invalidTaskCanceledBy
            case "invalid_task_from": .invalidTaskFrom
            case "invalid_task_limit": .invalidTaskLimit
            case "invalid_task_reverse": .invalidTaskReverse
            case "invalid_task_statuses": .invalidTaskStatuses
            case "invalid_task_types": .invalidTaskTypes
            case "invalid_task_uids": .invalidTaskUids
            case "invalid_batch_uids": .invalidBatchUids
            case "io_error": .ioError
            case "feature_not_enabled": .featureNotEnabled
            case "malformed_payload": .malformedPayload
            case "max_fields_limit_exceeded": .maxFieldsLimitExceeded
            case "missing_api_key_actions": .missingApiKeyActions
            case "missing_api_key_expires_at": .missingApiKeyExpiresAt
            case "missing_api_key_indexes": .missingApiKeyIndexes
            case "missing_authorization_header": .missingAuthorizationHeader
            case "missing_content_type": .missingContentType
            case "missing_document_id": .missingDocumentId
            case "missing_facet_search_facet_name": .missingFacetSearchFacetName
            case "missing_index_uid": .missingIndexUid
            case "missing_master_key": .missingMasterKey
            case "missing_network_url": .missingNetworkUrl
            case "missing_payload": .missingPayload
            case "missing_search_hybrid": .missingSearchHybrid
            case "missing_swap_indexes": .missingSwapIndexes
            case "missing_task_filters": .missingTaskFilters
            case "network_version_mismatch": .networkVersionMismatch
            case "no_space_left_on_device": .noSpaceLeftOnDevice
            case "not_leader": .notLeader
            case "payload_too_large": .payloadTooLarge
            case "remote_bad_response": .remoteBadResponse
            case "remote_bad_request": .remoteBadRequest
            case "unknown_remote": .unknownRemote
            case "remote_could_not_send_request": .remoteCouldNotSendRequest
            case "remote_invalid_api_key": .remoteInvalidApiKey
            case "remote_remote_error": .remoteRemoteError
            case "remote_timeout": .remoteTimeout
            case "too_many_search_requests": .tooManySearchRequests
            case "task_not_found": .taskNotFound
            case "task_file_not_found": .taskFileNotFound
            case "batch_not_found": .batchNotFound
            case "too_many_open_files": .tooManyOpenFiles
            case "too_many_vectors": .tooManyVectors
            case "unexpected_network_previous_remotes": .unexpectedNetworkPreviousRemotes
            case "network_version_too_old": .networkVersionTooOld
            case "unprocessed_network_task": .unprocessedNetworkTask
            case "unretrievable_document": .unretrievableDocument
            case "unretrievable_error_code": .unretrievableErrorCode
            case "unsupported_media_type": .unsupportedMediaType
            case "invalid_s3_snapshot_request": .invalidS3SnapshotRequest
            case "invalid_s3_snapshot_parameters": .invalidS3SnapshotParameters
            case "s3_snapshot_server_error": .s3SnapshotServerError
            case "vector_embedding_error": .vectorEmbeddingError
            case "not_found_similar_id": .notFoundSimilarId
            case "invalid_document_edition_context": .invalidDocumentEditionContext
            case "invalid_document_edition_function_filter": .invalidDocumentEditionFunctionFilter
            case "edit_documents_by_function_error": .editDocumentsByFunctionError
            case "invalid_settings_index_chat": .invalidSettingsIndexChat
            case "invalid_export_url": .invalidExportUrl
            case "invalid_export_api_key": .invalidExportApiKey
            case "invalid_export_payload_size": .invalidExportPayloadSize
            case "invalid_export_indexes_patterns": .invalidExportIndexesPatterns
            case "invalid_export_index_filter": .invalidExportIndexFilter
            case "invalid_export_index_override_settings": .invalidExportIndexOverrideSettings
            case "unimplemented_external_function_calling": .unimplementedExternalFunctionCalling
            case "unimplemented_non_streaming_chat_completions": .unimplementedNonStreamingChatCompletions
            case "unimplemented_multi_choice_chat_completions": .unimplementedMultiChoiceChatCompletions
            case "chat_not_found": .chatNotFound
            case "invalid_chat_setting_document_template": .invalidChatSettingDocumentTemplate
            case "invalid_chat_completion_org_id": .invalidChatCompletionOrgId
            case "invalid_chat_completion_project_id": .invalidChatCompletionProjectId
            case "invalid_chat_completion_api_version": .invalidChatCompletionApiVersion
            case "invalid_chat_completion_deployment_id": .invalidChatCompletionDeploymentId
            case "invalid_chat_completion_source": .invalidChatCompletionSource
            case "invalid_chat_completion_base_api": .invalidChatCompletionBaseApi
            case "invalid_chat_completion_api_key": .invalidChatCompletionApiKey
            case "invalid_chat_completion_prompts": .invalidChatCompletionPrompts
            case "invalid_chat_completion_system_prompt": .invalidChatCompletionSystemPrompt
            case "invalid_chat_completion_search_description_prompt": .invalidChatCompletionSearchDescriptionPrompt
            case "invalid_chat_completion_search_query_param_prompt": .invalidChatCompletionSearchQueryParamPrompt
            case "invalid_chat_completion_search_filter_param_prompt": .invalidChatCompletionSearchFilterParamPrompt
            case "invalid_chat_completion_search_index_uid_param_prompt": .invalidChatCompletionSearchIndexUidParamPrompt
            case "invalid_chat_completion_pre_query_prompt": .invalidChatCompletionPreQueryPrompt
            case "invalid_index_fields_filter": .invalidIndexFieldsFilter
            case "invalid_index_fields_filter_attribute_patterns": .invalidIndexFieldsFilterAttributePatterns
            case "invalid_index_fields_filter_displayed": .invalidIndexFieldsFilterDisplayed
            case "invalid_index_fields_filter_searchable": .invalidIndexFieldsFilterSearchable
            case "invalid_index_fields_filter_sortable": .invalidIndexFieldsFilterSortable
            case "invalid_index_fields_filter_distinct": .invalidIndexFieldsFilterDistinct
            case "invalid_index_fields_filter_ranking_rule": .invalidIndexFieldsFilterRankingRule
            case "invalid_index_fields_filter_filterable": .invalidIndexFieldsFilterFilterable
            case "requires_enterprise_edition": .requiresEnterpriseEdition
            case "invalid_render_template": .invalidRenderTemplate
            case "invalid_render_input": .invalidRenderInput
            case "render_document_not_found": .renderDocumentNotFound
            case "template_parsing_error": .templateParsingError
            case "template_rendering_error": .templateRenderingError
            case "invalid_webhooks": .invalidWebhooks
            case "invalid_webhook_url": .invalidWebhookUrl
            case "invalid_webhook_headers": .invalidWebhookHeaders
            case "immutable_webhook": .immutableWebhook
            case "invalid_webhook_uuid": .invalidWebhookUuid
            case "webhook_not_found": .webhookNotFound
            case "immutable_webhook_uuid": .immutableWebhookUuid
            case "immutable_webhook_is_editable": .immutableWebhookIsEditable
            case "invalid_dynamic_search_rule_uid": .invalidDynamicSearchRuleUid
            case "invalid_dynamic_search_rule_offset": .invalidDynamicSearchRuleOffset
            case "invalid_dynamic_search_rule_limit": .invalidDynamicSearchRuleLimit
            case "invalid_dynamic_search_rule_filter": .invalidDynamicSearchRuleFilter
            case "invalid_dynamic_search_rule_show_target": .invalidDynamicSearchRuleShowTarget
            case "invalid_dynamic_search_rule_description": .invalidDynamicSearchRuleDescription
            case "invalid_dynamic_search_rule_priority": .invalidDynamicSearchRulePriority
            case "invalid_dynamic_search_rule_active": .invalidDynamicSearchRuleActive
            case "invalid_dynamic_search_rule_conditions": .invalidDynamicSearchRuleConditions
            case "invalid_dynamic_search_rule_actions": .invalidDynamicSearchRuleActions
            case "invalid_dynamic_search_rule_filter_query": .invalidDynamicSearchRuleFilterQuery
            case "invalid_dynamic_search_rule_filter_active": .invalidDynamicSearchRuleFilterActive
            case "dynamic_search_rule_not_found": .dynamicSearchRuleNotFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKeyAlreadyExists: "api_key_already_exists"
        case .apiKeyNotFound: "api_key_not_found"
        case .indexScopedApiKeyWithGlobalAction: "index_scoped_api_key_with_global_action"
        case .badParameter: "bad_parameter"
        case .badRequest: "bad_request"
        case .databaseSizeLimitReached: "database_size_limit_reached"
        case .documentNotFound: "document_not_found"
        case .dumpAlreadyProcessing: "dump_already_processing"
        case .dumpNotFound: "dump_not_found"
        case .dumpProcessFailed: "dump_process_failed"
        case .duplicateIndexFound: "duplicate_index_found"
        case .immutableApiKeyActions: "immutable_api_key_actions"
        case .immutableApiKeyCreatedAt: "immutable_api_key_created_at"
        case .immutableApiKeyExpiresAt: "immutable_api_key_expires_at"
        case .immutableApiKeyIndexes: "immutable_api_key_indexes"
        case .immutableApiKeyKey: "immutable_api_key_key"
        case .immutableApiKeyUid: "immutable_api_key_uid"
        case .immutableApiKeyUpdatedAt: "immutable_api_key_updated_at"
        case .immutableIndexCreatedAt: "immutable_index_created_at"
        case .immutableIndexUpdatedAt: "immutable_index_updated_at"
        case .importTaskAlreadyReceived: "import_task_already_received"
        case .importTaskUnknownRemote: "import_task_unknown_remote"
        case .receiveImportFinishedUnknownRemote: "receive_import_finished_unknown_remote"
        case .importTaskWithoutNetworkTask: "import_task_without_network_task"
        case .indexAlreadyExists: "index_already_exists"
        case .indexCreationFailed: "index_creation_failed"
        case .indexNotFound: "index_not_found"
        case .indexPrimaryKeyAlreadyExists: "index_primary_key_already_exists"
        case .indexPrimaryKeyMultipleCandidatesFound: "index_primary_key_multiple_candidates_found"
        case .indexPrimaryKeyNoCandidateFound: "index_primary_key_no_candidate_found"
        case .`internal`: "internal"
        case .invalidApiKey: "invalid_api_key"
        case .invalidApiKeyActions: "invalid_api_key_actions"
        case .invalidApiKeyDescription: "invalid_api_key_description"
        case .invalidApiKeyExpiresAt: "invalid_api_key_expires_at"
        case .invalidApiKeyIndexes: "invalid_api_key_indexes"
        case .invalidApiKeyLimit: "invalid_api_key_limit"
        case .invalidApiKeyName: "invalid_api_key_name"
        case .invalidApiKeyOffset: "invalid_api_key_offset"
        case .invalidApiKeyUid: "invalid_api_key_uid"
        case .invalidContentType: "invalid_content_type"
        case .invalidDocumentCsvDelimiter: "invalid_document_csv_delimiter"
        case .invalidDocumentFields: "invalid_document_fields"
        case .invalidDocumentRetrieveVectors: "invalid_document_retrieve_vectors"
        case .missingDocumentFilter: "missing_document_filter"
        case .missingDocumentEditionFunction: "missing_document_edition_function"
        case .inconsistentDocumentChangeHeaders: "inconsistent_document_change_headers"
        case .invalidDocumentFilter: "invalid_document_filter"
        case .invalidDocumentSort: "invalid_document_sort"
        case .invalidDocumentUseNetwork: "invalid_document_use_network"
        case .invalidDocumentRetrieve: "invalid_document_retrieve"
        case .invalidDocumentGeoField: "invalid_document_geo_field"
        case .unsupportedSettingForLegacyIndexer: "unsupported_setting_for_legacy_indexer"
        case .invalidDocumentGeojsonField: "invalid_document_geojson_field"
        case .invalidHeaderValue: "invalid_header_value"
        case .invalidVectorDimensions: "invalid_vector_dimensions"
        case .invalidVectorsType: "invalid_vectors_type"
        case .invalidDocumentId: "invalid_document_id"
        case .invalidDocumentIds: "invalid_document_ids"
        case .invalidDocumentLimit: "invalid_document_limit"
        case .invalidDocumentOffset: "invalid_document_offset"
        case .invalidSearchEmbedder: "invalid_search_embedder"
        case .invalidSimilarEmbedder: "invalid_similar_embedder"
        case .invalidSearchHybridQuery: "invalid_search_hybrid_query"
        case .invalidIndexLimit: "invalid_index_limit"
        case .invalidIndexOffset: "invalid_index_offset"
        case .invalidIndexPrimaryKey: "invalid_index_primary_key"
        case .invalidIndexCustomMetadata: "invalid_index_custom_metadata"
        case .invalidSkipCreation: "invalid_skip_creation"
        case .invalidIndexUid: "invalid_index_uid"
        case .invalidMultiSearchFacets: "invalid_multi_search_facets"
        case .invalidMultiSearchFacetsByIndex: "invalid_multi_search_facets_by_index"
        case .invalidMultiSearchFacetOrder: "invalid_multi_search_facet_order"
        case .invalidMultiSearchQueryPersonalization: "invalid_multi_search_query_personalization"
        case .invalidMultiSearchQueryShowPerformanceDetails: "invalid_multi_search_query_show_performance_details"
        case .invalidMultiSearchFederated: "invalid_multi_search_federated"
        case .invalidMultiSearchFederationOptions: "invalid_multi_search_federation_options"
        case .invalidMultiSearchMaxValuesPerFacet: "invalid_multi_search_max_values_per_facet"
        case .invalidMultiSearchMergeFacets: "invalid_multi_search_merge_facets"
        case .invalidMultiSearchQueryFacets: "invalid_multi_search_query_facets"
        case .invalidMultiSearchDistinct: "invalid_multi_search_distinct"
        case .invalidMultiSearchQueryPagination: "invalid_multi_search_query_pagination"
        case .invalidMultiSearchQueryRankingRules: "invalid_multi_search_query_ranking_rules"
        case .invalidMultiSearchQueryPosition: "invalid_multi_search_query_position"
        case .invalidMultiSearchRemote: "invalid_multi_search_remote"
        case .invalidMultiSearchWeight: "invalid_multi_search_weight"
        case .invalidNetworkLeader: "invalid_network_leader"
        case .invalidNetworkRemotes: "invalid_network_remotes"
        case .invalidNetworkShards: "invalid_network_shards"
        case .invalidNetworkSelf: "invalid_network_self"
        case .invalidNetworkSearchApiKey: "invalid_network_search_api_key"
        case .invalidNetworkWriteApiKey: "invalid_network_write_api_key"
        case .invalidNetworkUrl: "invalid_network_url"
        case .invalidSearchAttributesToSearchOn: "invalid_search_attributes_to_search_on"
        case .invalidSearchAttributesToCrop: "invalid_search_attributes_to_crop"
        case .invalidSearchAttributesToHighlight: "invalid_search_attributes_to_highlight"
        case .invalidSimilarAttributesToRetrieve: "invalid_similar_attributes_to_retrieve"
        case .invalidSimilarRetrieveVectors: "invalid_similar_retrieve_vectors"
        case .invalidSearchAttributesToRetrieve: "invalid_search_attributes_to_retrieve"
        case .invalidSearchRankingScoreThreshold: "invalid_search_ranking_score_threshold"
        case .invalidSimilarRankingScoreThreshold: "invalid_similar_ranking_score_threshold"
        case .invalidSearchRetrieveVectors: "invalid_search_retrieve_vectors"
        case .invalidSearchCropLength: "invalid_search_crop_length"
        case .invalidSearchCropMarker: "invalid_search_crop_marker"
        case .invalidSearchFacets: "invalid_search_facets"
        case .invalidSearchSemanticRatio: "invalid_search_semantic_ratio"
        case .invalidSearchLocales: "invalid_search_locales"
        case .invalidFacetSearchExhaustiveFacetCount: "invalid_facet_search_exhaustive_facet_count"
        case .invalidFacetSearchFacetName: "invalid_facet_search_facet_name"
        case .invalidSimilarId: "invalid_similar_id"
        case .invalidSearchFilter: "invalid_search_filter"
        case .invalidSimilarFilter: "invalid_similar_filter"
        case .invalidSearchHighlightPostTag: "invalid_search_highlight_post_tag"
        case .invalidSearchHighlightPreTag: "invalid_search_highlight_pre_tag"
        case .invalidSearchHitsPerPage: "invalid_search_hits_per_page"
        case .invalidSimilarLimit: "invalid_similar_limit"
        case .invalidSearchLimit: "invalid_search_limit"
        case .invalidSearchMatchingStrategy: "invalid_search_matching_strategy"
        case .invalidSimilarOffset: "invalid_similar_offset"
        case .invalidSearchOffset: "invalid_search_offset"
        case .invalidSearchPage: "invalid_search_page"
        case .invalidSearchQ: "invalid_search_q"
        case .invalidFacetSearchQuery: "invalid_facet_search_query"
        case .invalidFacetSearchName: "invalid_facet_search_name"
        case .facetSearchDisabled: "facet_search_disabled"
        case .invalidSearchVector: "invalid_search_vector"
        case .invalidSearchMedia: "invalid_search_media"
        case .invalidSearchShowMatchesPosition: "invalid_search_show_matches_position"
        case .invalidSearchShowRankingScore: "invalid_search_show_ranking_score"
        case .invalidSimilarShowRankingScore: "invalid_similar_show_ranking_score"
        case .invalidSearchShowRankingScoreDetails: "invalid_search_show_ranking_score_details"
        case .invalidSearchShowPerformanceDetails: "invalid_search_show_performance_details"
        case .invalidSearchUseNetwork: "invalid_search_use_network"
        case .invalidSimilarShowRankingScoreDetails: "invalid_similar_show_ranking_score_details"
        case .invalidSimilarShowPerformanceDetails: "invalid_similar_show_performance_details"
        case .invalidSearchSort: "invalid_search_sort"
        case .invalidSearchDistinct: "invalid_search_distinct"
        case .invalidSearchPersonalize: "invalid_search_personalize"
        case .invalidSearchPersonalizeUserContext: "invalid_search_personalize_user_context"
        case .invalidSearchMediaAndVector: "invalid_search_media_and_vector"
        case .invalidSettingsDisplayedAttributes: "invalid_settings_displayed_attributes"
        case .invalidSettingsDistinctAttribute: "invalid_settings_distinct_attribute"
        case .invalidSettingsProximityPrecision: "invalid_settings_proximity_precision"
        case .invalidSettingsFacetSearch: "invalid_settings_facet_search"
        case .invalidSettingsPrefixSearch: "invalid_settings_prefix_search"
        case .invalidSettingsFaceting: "invalid_settings_faceting"
        case .invalidSettingsFilterableAttributes: "invalid_settings_filterable_attributes"
        case .invalidSettingsForeignKeys: "invalid_settings_foreign_keys"
        case .invalidSettingsPagination: "invalid_settings_pagination"
        case .invalidSettingsSearchCutoffMs: "invalid_settings_search_cutoff_ms"
        case .invalidSettingsEmbedders: "invalid_settings_embedders"
        case .invalidSettingsRankingRules: "invalid_settings_ranking_rules"
        case .invalidSettingsSearchableAttributes: "invalid_settings_searchable_attributes"
        case .invalidSettingsSortableAttributes: "invalid_settings_sortable_attributes"
        case .invalidSettingsStopWords: "invalid_settings_stop_words"
        case .invalidSettingsNonSeparatorTokens: "invalid_settings_non_separator_tokens"
        case .invalidSettingsSeparatorTokens: "invalid_settings_separator_tokens"
        case .invalidSettingsDictionary: "invalid_settings_dictionary"
        case .invalidSettingsSynonyms: "invalid_settings_synonyms"
        case .invalidSettingsTypoTolerance: "invalid_settings_typo_tolerance"
        case .invalidSettingsWordPosition: "invalid_settings_word_position"
        case .invalidSettingsLocalizedAttributes: "invalid_settings_localized_attributes"
        case .invalidState: "invalid_state"
        case .invalidStatsShowInternalDatabaseSizes: "invalid_stats_show_internal_database_sizes"
        case .invalidStatsSizeFormat: "invalid_stats_size_format"
        case .invalidStoreFile: "invalid_store_file"
        case .invalidSwapDuplicateIndexFound: "invalid_swap_duplicate_index_found"
        case .invalidSwapIndexes: "invalid_swap_indexes"
        case .invalidSwapRename: "invalid_swap_rename"
        case .invalidTaskAfterEnqueuedAt: "invalid_task_after_enqueued_at"
        case .invalidTaskAfterFinishedAt: "invalid_task_after_finished_at"
        case .invalidTaskAfterStartedAt: "invalid_task_after_started_at"
        case .invalidTaskBeforeEnqueuedAt: "invalid_task_before_enqueued_at"
        case .invalidTaskBeforeFinishedAt: "invalid_task_before_finished_at"
        case .invalidTaskBeforeStartedAt: "invalid_task_before_started_at"
        case .invalidTaskCanceledBy: "invalid_task_canceled_by"
        case .invalidTaskFrom: "invalid_task_from"
        case .invalidTaskLimit: "invalid_task_limit"
        case .invalidTaskReverse: "invalid_task_reverse"
        case .invalidTaskStatuses: "invalid_task_statuses"
        case .invalidTaskTypes: "invalid_task_types"
        case .invalidTaskUids: "invalid_task_uids"
        case .invalidBatchUids: "invalid_batch_uids"
        case .ioError: "io_error"
        case .featureNotEnabled: "feature_not_enabled"
        case .malformedPayload: "malformed_payload"
        case .maxFieldsLimitExceeded: "max_fields_limit_exceeded"
        case .missingApiKeyActions: "missing_api_key_actions"
        case .missingApiKeyExpiresAt: "missing_api_key_expires_at"
        case .missingApiKeyIndexes: "missing_api_key_indexes"
        case .missingAuthorizationHeader: "missing_authorization_header"
        case .missingContentType: "missing_content_type"
        case .missingDocumentId: "missing_document_id"
        case .missingFacetSearchFacetName: "missing_facet_search_facet_name"
        case .missingIndexUid: "missing_index_uid"
        case .missingMasterKey: "missing_master_key"
        case .missingNetworkUrl: "missing_network_url"
        case .missingPayload: "missing_payload"
        case .missingSearchHybrid: "missing_search_hybrid"
        case .missingSwapIndexes: "missing_swap_indexes"
        case .missingTaskFilters: "missing_task_filters"
        case .networkVersionMismatch: "network_version_mismatch"
        case .noSpaceLeftOnDevice: "no_space_left_on_device"
        case .notLeader: "not_leader"
        case .payloadTooLarge: "payload_too_large"
        case .remoteBadResponse: "remote_bad_response"
        case .remoteBadRequest: "remote_bad_request"
        case .unknownRemote: "unknown_remote"
        case .remoteCouldNotSendRequest: "remote_could_not_send_request"
        case .remoteInvalidApiKey: "remote_invalid_api_key"
        case .remoteRemoteError: "remote_remote_error"
        case .remoteTimeout: "remote_timeout"
        case .tooManySearchRequests: "too_many_search_requests"
        case .taskNotFound: "task_not_found"
        case .taskFileNotFound: "task_file_not_found"
        case .batchNotFound: "batch_not_found"
        case .tooManyOpenFiles: "too_many_open_files"
        case .tooManyVectors: "too_many_vectors"
        case .unexpectedNetworkPreviousRemotes: "unexpected_network_previous_remotes"
        case .networkVersionTooOld: "network_version_too_old"
        case .unprocessedNetworkTask: "unprocessed_network_task"
        case .unretrievableDocument: "unretrievable_document"
        case .unretrievableErrorCode: "unretrievable_error_code"
        case .unsupportedMediaType: "unsupported_media_type"
        case .invalidS3SnapshotRequest: "invalid_s3_snapshot_request"
        case .invalidS3SnapshotParameters: "invalid_s3_snapshot_parameters"
        case .s3SnapshotServerError: "s3_snapshot_server_error"
        case .vectorEmbeddingError: "vector_embedding_error"
        case .notFoundSimilarId: "not_found_similar_id"
        case .invalidDocumentEditionContext: "invalid_document_edition_context"
        case .invalidDocumentEditionFunctionFilter: "invalid_document_edition_function_filter"
        case .editDocumentsByFunctionError: "edit_documents_by_function_error"
        case .invalidSettingsIndexChat: "invalid_settings_index_chat"
        case .invalidExportUrl: "invalid_export_url"
        case .invalidExportApiKey: "invalid_export_api_key"
        case .invalidExportPayloadSize: "invalid_export_payload_size"
        case .invalidExportIndexesPatterns: "invalid_export_indexes_patterns"
        case .invalidExportIndexFilter: "invalid_export_index_filter"
        case .invalidExportIndexOverrideSettings: "invalid_export_index_override_settings"
        case .unimplementedExternalFunctionCalling: "unimplemented_external_function_calling"
        case .unimplementedNonStreamingChatCompletions: "unimplemented_non_streaming_chat_completions"
        case .unimplementedMultiChoiceChatCompletions: "unimplemented_multi_choice_chat_completions"
        case .chatNotFound: "chat_not_found"
        case .invalidChatSettingDocumentTemplate: "invalid_chat_setting_document_template"
        case .invalidChatCompletionOrgId: "invalid_chat_completion_org_id"
        case .invalidChatCompletionProjectId: "invalid_chat_completion_project_id"
        case .invalidChatCompletionApiVersion: "invalid_chat_completion_api_version"
        case .invalidChatCompletionDeploymentId: "invalid_chat_completion_deployment_id"
        case .invalidChatCompletionSource: "invalid_chat_completion_source"
        case .invalidChatCompletionBaseApi: "invalid_chat_completion_base_api"
        case .invalidChatCompletionApiKey: "invalid_chat_completion_api_key"
        case .invalidChatCompletionPrompts: "invalid_chat_completion_prompts"
        case .invalidChatCompletionSystemPrompt: "invalid_chat_completion_system_prompt"
        case .invalidChatCompletionSearchDescriptionPrompt: "invalid_chat_completion_search_description_prompt"
        case .invalidChatCompletionSearchQueryParamPrompt: "invalid_chat_completion_search_query_param_prompt"
        case .invalidChatCompletionSearchFilterParamPrompt: "invalid_chat_completion_search_filter_param_prompt"
        case .invalidChatCompletionSearchIndexUidParamPrompt: "invalid_chat_completion_search_index_uid_param_prompt"
        case .invalidChatCompletionPreQueryPrompt: "invalid_chat_completion_pre_query_prompt"
        case .invalidIndexFieldsFilter: "invalid_index_fields_filter"
        case .invalidIndexFieldsFilterAttributePatterns: "invalid_index_fields_filter_attribute_patterns"
        case .invalidIndexFieldsFilterDisplayed: "invalid_index_fields_filter_displayed"
        case .invalidIndexFieldsFilterSearchable: "invalid_index_fields_filter_searchable"
        case .invalidIndexFieldsFilterSortable: "invalid_index_fields_filter_sortable"
        case .invalidIndexFieldsFilterDistinct: "invalid_index_fields_filter_distinct"
        case .invalidIndexFieldsFilterRankingRule: "invalid_index_fields_filter_ranking_rule"
        case .invalidIndexFieldsFilterFilterable: "invalid_index_fields_filter_filterable"
        case .requiresEnterpriseEdition: "requires_enterprise_edition"
        case .invalidRenderTemplate: "invalid_render_template"
        case .invalidRenderInput: "invalid_render_input"
        case .renderDocumentNotFound: "render_document_not_found"
        case .templateParsingError: "template_parsing_error"
        case .templateRenderingError: "template_rendering_error"
        case .invalidWebhooks: "invalid_webhooks"
        case .invalidWebhookUrl: "invalid_webhook_url"
        case .invalidWebhookHeaders: "invalid_webhook_headers"
        case .immutableWebhook: "immutable_webhook"
        case .invalidWebhookUuid: "invalid_webhook_uuid"
        case .webhookNotFound: "webhook_not_found"
        case .immutableWebhookUuid: "immutable_webhook_uuid"
        case .immutableWebhookIsEditable: "immutable_webhook_is_editable"
        case .invalidDynamicSearchRuleUid: "invalid_dynamic_search_rule_uid"
        case .invalidDynamicSearchRuleOffset: "invalid_dynamic_search_rule_offset"
        case .invalidDynamicSearchRuleLimit: "invalid_dynamic_search_rule_limit"
        case .invalidDynamicSearchRuleFilter: "invalid_dynamic_search_rule_filter"
        case .invalidDynamicSearchRuleShowTarget: "invalid_dynamic_search_rule_show_target"
        case .invalidDynamicSearchRuleDescription: "invalid_dynamic_search_rule_description"
        case .invalidDynamicSearchRulePriority: "invalid_dynamic_search_rule_priority"
        case .invalidDynamicSearchRuleActive: "invalid_dynamic_search_rule_active"
        case .invalidDynamicSearchRuleConditions: "invalid_dynamic_search_rule_conditions"
        case .invalidDynamicSearchRuleActions: "invalid_dynamic_search_rule_actions"
        case .invalidDynamicSearchRuleFilterQuery: "invalid_dynamic_search_rule_filter_query"
        case .invalidDynamicSearchRuleFilterActive: "invalid_dynamic_search_rule_filter_active"
        case .dynamicSearchRuleNotFound: "dynamic_search_rule_not_found"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ResponseError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "invalid_request": .invalidRequest
            case "auth": .auth
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .invalidRequest: "invalid_request"
        case .auth: "auth"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ResponseError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKeyAlreadyExists
        case apiKeyNotFound
        case indexScopedApiKeyWithGlobalAction
        case badParameter
        case badRequest
        case databaseSizeLimitReached
        case documentNotFound
        case dumpAlreadyProcessing
        case dumpNotFound
        case dumpProcessFailed
        case duplicateIndexFound
        case immutableApiKeyActions
        case immutableApiKeyCreatedAt
        case immutableApiKeyExpiresAt
        case immutableApiKeyIndexes
        case immutableApiKeyKey
        case immutableApiKeyUid
        case immutableApiKeyUpdatedAt
        case immutableIndexCreatedAt
        case immutableIndexUpdatedAt
        case importTaskAlreadyReceived
        case importTaskUnknownRemote
        case receiveImportFinishedUnknownRemote
        case importTaskWithoutNetworkTask
        case indexAlreadyExists
        case indexCreationFailed
        case indexNotFound
        case indexPrimaryKeyAlreadyExists
        case indexPrimaryKeyMultipleCandidatesFound
        case indexPrimaryKeyNoCandidateFound
        case `internal`
        case invalidApiKey
        case invalidApiKeyActions
        case invalidApiKeyDescription
        case invalidApiKeyExpiresAt
        case invalidApiKeyIndexes
        case invalidApiKeyLimit
        case invalidApiKeyName
        case invalidApiKeyOffset
        case invalidApiKeyUid
        case invalidContentType
        case invalidDocumentCsvDelimiter
        case invalidDocumentFields
        case invalidDocumentRetrieveVectors
        case missingDocumentFilter
        case missingDocumentEditionFunction
        case inconsistentDocumentChangeHeaders
        case invalidDocumentFilter
        case invalidDocumentSort
        case invalidDocumentUseNetwork
        case invalidDocumentRetrieve
        case invalidDocumentGeoField
        case unsupportedSettingForLegacyIndexer
        case invalidDocumentGeojsonField
        case invalidHeaderValue
        case invalidVectorDimensions
        case invalidVectorsType
        case invalidDocumentId
        case invalidDocumentIds
        case invalidDocumentLimit
        case invalidDocumentOffset
        case invalidSearchEmbedder
        case invalidSimilarEmbedder
        case invalidSearchHybridQuery
        case invalidIndexLimit
        case invalidIndexOffset
        case invalidIndexPrimaryKey
        case invalidIndexCustomMetadata
        case invalidSkipCreation
        case invalidIndexUid
        case invalidMultiSearchFacets
        case invalidMultiSearchFacetsByIndex
        case invalidMultiSearchFacetOrder
        case invalidMultiSearchQueryPersonalization
        case invalidMultiSearchQueryShowPerformanceDetails
        case invalidMultiSearchFederated
        case invalidMultiSearchFederationOptions
        case invalidMultiSearchMaxValuesPerFacet
        case invalidMultiSearchMergeFacets
        case invalidMultiSearchQueryFacets
        case invalidMultiSearchDistinct
        case invalidMultiSearchQueryPagination
        case invalidMultiSearchQueryRankingRules
        case invalidMultiSearchQueryPosition
        case invalidMultiSearchRemote
        case invalidMultiSearchWeight
        case invalidNetworkLeader
        case invalidNetworkRemotes
        case invalidNetworkShards
        case invalidNetworkSelf
        case invalidNetworkSearchApiKey
        case invalidNetworkWriteApiKey
        case invalidNetworkUrl
        case invalidSearchAttributesToSearchOn
        case invalidSearchAttributesToCrop
        case invalidSearchAttributesToHighlight
        case invalidSimilarAttributesToRetrieve
        case invalidSimilarRetrieveVectors
        case invalidSearchAttributesToRetrieve
        case invalidSearchRankingScoreThreshold
        case invalidSimilarRankingScoreThreshold
        case invalidSearchRetrieveVectors
        case invalidSearchCropLength
        case invalidSearchCropMarker
        case invalidSearchFacets
        case invalidSearchSemanticRatio
        case invalidSearchLocales
        case invalidFacetSearchExhaustiveFacetCount
        case invalidFacetSearchFacetName
        case invalidSimilarId
        case invalidSearchFilter
        case invalidSimilarFilter
        case invalidSearchHighlightPostTag
        case invalidSearchHighlightPreTag
        case invalidSearchHitsPerPage
        case invalidSimilarLimit
        case invalidSearchLimit
        case invalidSearchMatchingStrategy
        case invalidSimilarOffset
        case invalidSearchOffset
        case invalidSearchPage
        case invalidSearchQ
        case invalidFacetSearchQuery
        case invalidFacetSearchName
        case facetSearchDisabled
        case invalidSearchVector
        case invalidSearchMedia
        case invalidSearchShowMatchesPosition
        case invalidSearchShowRankingScore
        case invalidSimilarShowRankingScore
        case invalidSearchShowRankingScoreDetails
        case invalidSearchShowPerformanceDetails
        case invalidSearchUseNetwork
        case invalidSimilarShowRankingScoreDetails
        case invalidSimilarShowPerformanceDetails
        case invalidSearchSort
        case invalidSearchDistinct
        case invalidSearchPersonalize
        case invalidSearchPersonalizeUserContext
        case invalidSearchMediaAndVector
        case invalidSettingsDisplayedAttributes
        case invalidSettingsDistinctAttribute
        case invalidSettingsProximityPrecision
        case invalidSettingsFacetSearch
        case invalidSettingsPrefixSearch
        case invalidSettingsFaceting
        case invalidSettingsFilterableAttributes
        case invalidSettingsForeignKeys
        case invalidSettingsPagination
        case invalidSettingsSearchCutoffMs
        case invalidSettingsEmbedders
        case invalidSettingsRankingRules
        case invalidSettingsSearchableAttributes
        case invalidSettingsSortableAttributes
        case invalidSettingsStopWords
        case invalidSettingsNonSeparatorTokens
        case invalidSettingsSeparatorTokens
        case invalidSettingsDictionary
        case invalidSettingsSynonyms
        case invalidSettingsTypoTolerance
        case invalidSettingsWordPosition
        case invalidSettingsLocalizedAttributes
        case invalidState
        case invalidStatsShowInternalDatabaseSizes
        case invalidStatsSizeFormat
        case invalidStoreFile
        case invalidSwapDuplicateIndexFound
        case invalidSwapIndexes
        case invalidSwapRename
        case invalidTaskAfterEnqueuedAt
        case invalidTaskAfterFinishedAt
        case invalidTaskAfterStartedAt
        case invalidTaskBeforeEnqueuedAt
        case invalidTaskBeforeFinishedAt
        case invalidTaskBeforeStartedAt
        case invalidTaskCanceledBy
        case invalidTaskFrom
        case invalidTaskLimit
        case invalidTaskReverse
        case invalidTaskStatuses
        case invalidTaskTypes
        case invalidTaskUids
        case invalidBatchUids
        case ioError
        case featureNotEnabled
        case malformedPayload
        case maxFieldsLimitExceeded
        case missingApiKeyActions
        case missingApiKeyExpiresAt
        case missingApiKeyIndexes
        case missingAuthorizationHeader
        case missingContentType
        case missingDocumentId
        case missingFacetSearchFacetName
        case missingIndexUid
        case missingMasterKey
        case missingNetworkUrl
        case missingPayload
        case missingSearchHybrid
        case missingSwapIndexes
        case missingTaskFilters
        case networkVersionMismatch
        case noSpaceLeftOnDevice
        case notLeader
        case payloadTooLarge
        case remoteBadResponse
        case remoteBadRequest
        case unknownRemote
        case remoteCouldNotSendRequest
        case remoteInvalidApiKey
        case remoteRemoteError
        case remoteTimeout
        case tooManySearchRequests
        case taskNotFound
        case taskFileNotFound
        case batchNotFound
        case tooManyOpenFiles
        case tooManyVectors
        case unexpectedNetworkPreviousRemotes
        case networkVersionTooOld
        case unprocessedNetworkTask
        case unretrievableDocument
        case unretrievableErrorCode
        case unsupportedMediaType
        case invalidS3SnapshotRequest
        case invalidS3SnapshotParameters
        case s3SnapshotServerError
        case vectorEmbeddingError
        case notFoundSimilarId
        case invalidDocumentEditionContext
        case invalidDocumentEditionFunctionFilter
        case editDocumentsByFunctionError
        case invalidSettingsIndexChat
        case invalidExportUrl
        case invalidExportApiKey
        case invalidExportPayloadSize
        case invalidExportIndexesPatterns
        case invalidExportIndexFilter
        case invalidExportIndexOverrideSettings
        case unimplementedExternalFunctionCalling
        case unimplementedNonStreamingChatCompletions
        case unimplementedMultiChoiceChatCompletions
        case chatNotFound
        case invalidChatSettingDocumentTemplate
        case invalidChatCompletionOrgId
        case invalidChatCompletionProjectId
        case invalidChatCompletionApiVersion
        case invalidChatCompletionDeploymentId
        case invalidChatCompletionSource
        case invalidChatCompletionBaseApi
        case invalidChatCompletionApiKey
        case invalidChatCompletionPrompts
        case invalidChatCompletionSystemPrompt
        case invalidChatCompletionSearchDescriptionPrompt
        case invalidChatCompletionSearchQueryParamPrompt
        case invalidChatCompletionSearchFilterParamPrompt
        case invalidChatCompletionSearchIndexUidParamPrompt
        case invalidChatCompletionPreQueryPrompt
        case invalidIndexFieldsFilter
        case invalidIndexFieldsFilterAttributePatterns
        case invalidIndexFieldsFilterDisplayed
        case invalidIndexFieldsFilterSearchable
        case invalidIndexFieldsFilterSortable
        case invalidIndexFieldsFilterDistinct
        case invalidIndexFieldsFilterRankingRule
        case invalidIndexFieldsFilterFilterable
        case requiresEnterpriseEdition
        case invalidRenderTemplate
        case invalidRenderInput
        case renderDocumentNotFound
        case templateParsingError
        case templateRenderingError
        case invalidWebhooks
        case invalidWebhookUrl
        case invalidWebhookHeaders
        case immutableWebhook
        case invalidWebhookUuid
        case webhookNotFound
        case immutableWebhookUuid
        case immutableWebhookIsEditable
        case invalidDynamicSearchRuleUid
        case invalidDynamicSearchRuleOffset
        case invalidDynamicSearchRuleLimit
        case invalidDynamicSearchRuleFilter
        case invalidDynamicSearchRuleShowTarget
        case invalidDynamicSearchRuleDescription
        case invalidDynamicSearchRulePriority
        case invalidDynamicSearchRuleActive
        case invalidDynamicSearchRuleConditions
        case invalidDynamicSearchRuleActions
        case invalidDynamicSearchRuleFilterQuery
        case invalidDynamicSearchRuleFilterActive
        case dynamicSearchRuleNotFound
        case other(String)
    }
}

extension Meilisearch.ResponseError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case invalidRequest
        case auth
        case system
        case other(String)
    }
}
