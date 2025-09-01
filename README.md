# Repro steps

1. Clone this repo
2. Run `kubectl apply -f llama3-1b.yaml`
3. Wait until the pod is running
4. Run `kubectl port-forward deployment/llama3-1b 8080:8080`
5. In another terminal, run to confirm the model is working:
```bash
curl -s http://localhost:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "llama-3.2-1b-instruct",
    "messages": [{"role": "user", "content": "What is Kubernetes?"}],
    "max_tokens": 50
  }' | jq '.'
{
  "created": 1756705547,
  "object": "chat.completion",
  "id": "b18eb851-2d4e-4d76-8e05-bbe22c8b8950",
  "model": "llama-3.2-1b-instruct",
  "choices": [
    {
      "index": 0,
      "finish_reason": "stop",
      "message": {
        "role": "assistant",
        "content": "Kubernetes (also known as K8s) is an open-source container orchestration system for automating the deployment, scaling, and management of containerized applications. It was originally designed by Google and is now maintained by the Cloud Native Computing Foundation ("
      }
    }
  ],
  "usage": {
    "prompt_tokens": 15,
    "completion_tokens": 50,
    "total_tokens": 65
  }
}
```
6. Run the repro script `./holmes-test.sh` and observe the error:
```
5:47AM DBG Chat endpoint configuration read: &{PredictionOptions:{BasicModelRequest:{Model:Llama-3.2-1B-Instruct.Q4_K_M.gguf} Language: Translate:false N:0 TopP:0xc000852c60 TopK:0xc000852c68 Temperature:0xc000f75018 Maxtokens:0xc000852ca0 Echo:false Batch:0 IgnoreEOS:false RepeatPenalty:0 RepeatLastN:0 Keep:0 FrequencyPenalty:0 PresencePenalty:0 TFZ:0xc000852c98 TypicalP:0xc000852c90 Seed:0xc000852cb0 NegativePrompt: RopeFreqBase:0 RopeFreqScale:0 NegativePromptScale:0 ClipSkip:0 Tokenizer:} Name:llama-3.2-1b-instruct F16:0xc000852c48 Threads:0xc000852c50 Debug:0xc000faf318 Roles:map[] Embeddings:0xc000852ca9 Backend:llama TemplateConfig:{Chat:chat ChatMessage:chatMsg Completion:completion Edit: Functions:function UseTokenizerTemplate:false JoinChatMessagesByCharacter:<nil> Multimodal: JinjaTemplate:false ReplyPrefix:} KnownUsecaseStrings:[FLAG_CHAT FLAG_ANY FLAG_COMPLETION] KnownUsecases:<nil> Pipeline:{TTS: LLM: Transcription: VAD:} PromptStrings:[] InputStrings:[] InputToken:[] functionCallString: functionCallNameString: ResponseFormat: ResponseFormatMap:map[] FunctionsConfig:{DisableNoAction:true GrammarConfig:{ParallelCalls:false DisableParallelNewLines:false MixedMode:false NoMixedFreeString:false NoGrammar:true Prefix: ExpectStringsAfterJSON:false PropOrder: SchemaType: GrammarTriggers:[]} NoActionFunctionName: NoActionDescriptionName: ResponseRegex:[<function=(?P<name>\w+)>(?P<arguments>.*)</function>] JSONRegexMatch:[] ArgumentRegex:[] ArgumentRegexKey: ArgumentRegexValue: ReplaceFunctionResults:[] ReplaceLLMResult:[] CaptureLLMResult:[] FunctionNameKey: FunctionArgumentsKey:} FeatureFlag:map[] LLMConfig:{SystemPrompt: TensorSplit: MainGPU: RMSNormEps:0 NGQA:0 PromptCachePath: PromptCacheAll:false PromptCacheRO:false MirostatETA:0xc000852c88 MirostatTAU:0xc000852c80 Mirostat:0xc000852c78 NGPULayers:0xc001f299d8 MMap:0xc000852ca8 MMlock:0xc000852ca9 LowVRAM:0xc000852ca9 Reranking:0xc000852ca9 Grammar: StopWords:[<|im_end|> <dummy32000> <|eot_id|> <|end_of_text|>] Cutstrings:[] ExtractRegex:[] TrimSpace:[] TrimSuffix:[] ContextSize:0xc000852c38 NUMA:false LoraAdapter: LoraBase: LoraAdapters:[] LoraScales:[] LoraScale:0 NoMulMatQ:false DraftModel: NDraft:0 Quantization: LoadFormat: GPUMemoryUtilization:0 TrustRemoteCode:false EnforceEager:false SwapSpace:0 MaxModelLen:0 TensorParallelSize:0 DisableLogStatus:false DType: LimitMMPerPrompt:{LimitImagePerPrompt:0 LimitVideoPerPrompt:0 LimitAudioPerPrompt:0} MMProj: FlashAttention:false NoKVOffloading:false CacheTypeK: CacheTypeV: RopeScaling: ModelType: YarnExtFactor:0 YarnAttnFactor:0 YarnBetaFast:0 YarnBetaSlow:0 CFGScale:0} Diffusers:{CUDA:false PipelineType: SchedulerType: EnableParameters: IMG2IMG:false ClipSkip:0 ClipModel: ClipSubFolder: ControlNet:} Step:0 GRPC:{Attempts:0 AttemptsSleepTime:0} TTSConfig:{Voice: AudioPath:} CUDA:false DownloadFiles:[] Description: Usage: Options:[] Overrides:[]}
5:47AM DBG Response needs to process functions
panic: interface conversion: interface {} is []interface {}, not string

goroutine 89 [running]:
github.com/mudler/LocalAI/pkg/functions/grammars.(*JSONSchemaConverter).visit(0xc0017484b0, 0xc00078b350, {0xc00177c800, 0x1a}, 0xc0004a18f0)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/grammars/json_schema.go:65 +0x14a6
github.com/mudler/LocalAI/pkg/functions/grammars.(*JSONSchemaConverter).visit(0xc0017484b0, 0xc00078b290, {0xc001782498, 0x11}, 0xc0004a18f0)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/grammars/json_schema.go:150 +0xc45
github.com/mudler/LocalAI/pkg/functions/grammars.(*JSONSchemaConverter).visit(0xc0017484b0, 0xc00078b1a0, {0xc002429200, 0x7}, 0xc0004a18f0)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/grammars/json_schema.go:150 +0xc45
github.com/mudler/LocalAI/pkg/functions/grammars.(*JSONSchemaConverter).visit(0xc0017484b0, 0xc0004a18f0, {0x0, 0x0}, 0xc0004a18f0)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/grammars/json_schema.go:80 +0x136e
github.com/mudler/LocalAI/pkg/functions/grammars.(*JSONSchemaConverter).Grammar(0xc0017484b0, 0xc0004a18f0, {0xc00051a6f0, 0x1, 0x1})
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/grammars/json_schema.go:206 +0x7d
github.com/mudler/LocalAI/pkg/functions/grammars.(*JSONSchemaConverter).GrammarFromBytes(0xc0017484b0, {0xc00174a000, 0x35cc, 0x3800}, {0xc00051a6f0, 0x1, 0x1})
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/grammars/json_schema.go:219 +0x9e
github.com/mudler/LocalAI/pkg/functions.JSONFunctionStructure.Grammar({{0xc0003bea08, 0x3f, 0x4a}, {0x0, 0x0, 0x0}, 0x0}, {0xc00051a6f0, 0x1, 0x1})
        /home/sozercan/go/src/github.com/mudlar/LocalAI/pkg/functions/function_structure.go:30 +0x178
github.com/mudler/LocalAI/core/http/routes.RegisterOpenAIRoutes.ChatEndpoint.func15(0xc000bbe308)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/core/http/endpoints/openai/chat.go:280 +0xeae
github.com/gofiber/fiber/v2.(*Ctx).Next(0xc000bed808?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1031 +0x3d
github.com/mudler/LocalAI/core/http/middleware.(*RequestExtractor).SetOpenAIRequest(0xc001f2f890, 0xc000bbe308)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/core/http/middleware/request.go:184 +0x3b3
github.com/gofiber/fiber/v2.(*Ctx).Next(0xc0002f50e0?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1031 +0x3d
github.com/mudler/LocalAI/core/http/routes.RegisterOpenAIRoutes.(*RequestExtractor).SetModelAndConfig.func12(0xc000bbe308)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/core/http/middleware/request.go:145 +0x3aa
github.com/gofiber/fiber/v2.(*Ctx).Next(0xc000438070?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1031 +0x3d
github.com/mudler/LocalAI/core/http/routes.RegisterOpenAIRoutes.(*RequestExtractor).BuildFilteredFirstAvailableDefaultModel.func11(0xc000bbe308)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/core/http/middleware/request.go:107 +0x151
github.com/gofiber/fiber/v2.(*App).next(0xc0001c6a08, 0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/router.go:145 +0x1a8
github.com/gofiber/fiber/v2.(*Ctx).Next(0x1?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1034 +0x4d
github.com/dave-gray101/v2keyauth.init.func1(0xc00059e637?)
        /home/sozercan/go/pkg/mod/github.com/dave-gray101/v2keyauth@v0.0.0-20240624150259-c45d584d25e2/config.go:50 +0x13
github.com/dave-gray101/v2keyauth.New.func1(0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/dave-gray101/v2keyauth@v0.0.0-20240624150259-c45d584d25e2/keyauth.go:63 +0xf8
github.com/gofiber/fiber/v2.(*App).next(0xc0001c6a08, 0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/router.go:145 +0x1a8
github.com/gofiber/fiber/v2.(*Ctx).Next(0xc000bbe308?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1034 +0x4d
github.com/gofiber/fiber/v2/middleware/favicon.New.func1(0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/middleware/favicon/favicon.go:121 +0xa5
github.com/gofiber/fiber/v2.(*Ctx).Next(0xc000bbe308?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1031 +0x3d
github.com/mudler/LocalAI/core/http.API.LocalAIMetricsAPIMiddleware.func10(0xc000bbe308)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/core/http/endpoints/localai/metrics.go:41 +0xa5
github.com/gofiber/fiber/v2.(*Ctx).Next(0xc000bbe308?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1031 +0x3d
github.com/gofiber/contrib/fiberzerolog.New.func1(0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/gofiber/contrib/fiberzerolog@v1.0.2/zerolog.go:36 +0xb7
github.com/gofiber/fiber/v2.(*App).next(0xc0001c6a08, 0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/router.go:145 +0x1a8
github.com/gofiber/fiber/v2.(*Ctx).Next(0x1d2f000?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/ctx.go:1034 +0x4d
github.com/mudler/LocalAI/core/http.API.StripPathPrefix.func7(0xc000bbe308)
        /home/sozercan/go/src/github.com/mudlar/LocalAI/core/http/middleware/strippathprefix.go:34 +0x1b6
github.com/gofiber/fiber/v2.(*App).next(0xc0001c6a08, 0xc000bbe308)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/router.go:145 +0x1a8
github.com/gofiber/fiber/v2.(*App).handler(0xc0001c6a08, 0x4ba993?)
        /home/sozercan/go/pkg/mod/github.com/gofiber/fiber/v2@v2.52.5/router.go:172 +0x69
github.com/valyala/fasthttp.(*Server).serveConn(0xc00079a6c8, {0x35bf8a8, 0xc001111028})
        /home/sozercan/go/pkg/mod/github.com/valyala/fasthttp@v1.55.0/server.go:2379 +0xe96
github.com/valyala/fasthttp.(*workerPool).workerFunc(0xc0008315e0, 0xc0002f5a40)
        /home/sozercan/go/pkg/mod/github.com/valyala/fasthttp@v1.55.0/workerpool.go:224 +0x91
github.com/valyala/fasthttp.(*workerPool).getCh.func1()
        /home/sozercan/go/pkg/mod/github.com/valyala/fasthttp@v1.55.0/workerpool.go:196 +0x32
created by github.com/valyala/fasthttp.(*workerPool).getCh in goroutine 1
        /home/sozercan/go/pkg/mod/github.com/valyala/fasthttp@v1.55.0/workerpool.go:195 +0x185
```