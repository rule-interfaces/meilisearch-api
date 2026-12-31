public import HTTP
public import HTTP_Router_Interface
public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Workspace.Chat {
    public struct Completions: Sendable {
        package let contract: MeilisearchContracts.API
        package let workspaceUid: String
    }
}

extension Meilisearch.Path.Workspace.Chat {
    public var completions: Meilisearch.Path.Workspace.Chat.Completions { .init(contract: contract, workspaceUid: workspaceUid) }
}

extension Meilisearch.Path.Workspace.Chat.Completions {
    public func create(
        messages: [Meilisearch.ChatCompletionRequestMessage],
        model: String,
        store: Bool? = nil,
        reasoningEffort: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        metadata: JSON? = nil,
        frequencyPenalty: Double? = nil,
        logitBias: JSON? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil,
        maxTokens: Int64? = nil,
        maxCompletionTokens: Int64? = nil,
        n: Int64? = nil,
        modalities: [MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Modalities]? = nil,
        prediction: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction? = nil,
        audio: Meilisearch.ChatCompletionAudio? = nil,
        presencePenalty: Double? = nil,
        responseFormat: Meilisearch.ResponseFormat? = nil,
        seed: Int64? = nil,
        serviceTier: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ServiceTier? = nil,
        stop: Meilisearch.Stop? = nil,
        streamOptions: Meilisearch.ChatCompletionStreamOptions? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        tools: [Meilisearch.ChatCompletionTool]? = nil,
        toolChoice: Meilisearch.ChatCompletionToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        user: String? = nil,
        functionCall: Meilisearch.ChatCompletionFunctionCall? = nil,
        functions: [Meilisearch.ChatCompletionFunctions]? = nil
    ) async throws(Meilisearch.Failure) -> HTTP.Stream<Meilisearch.ChatCompletionChunk, Meilisearch.Failure> {
        try await self.contract.chats.chat.completions.create(
            workspaceUid: self.workspaceUid,
            MeilisearchContracts.API.Chats.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                store: store,
                reasoningEffort: reasoningEffort,
                metadata: metadata,
                frequencyPenalty: frequencyPenalty,
                logitBias: logitBias,
                logprobs: logprobs,
                topLogprobs: topLogprobs,
                maxTokens: maxTokens,
                maxCompletionTokens: maxCompletionTokens,
                n: n,
                modalities: modalities,
                prediction: prediction,
                audio: audio,
                presencePenalty: presencePenalty,
                responseFormat: responseFormat,
                seed: seed,
                serviceTier: serviceTier,
                stop: stop,
                streamOptions: streamOptions,
                temperature: temperature,
                topP: topP,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                user: user,
                functionCall: functionCall,
                functions: functions
            )
        )
    }
}
