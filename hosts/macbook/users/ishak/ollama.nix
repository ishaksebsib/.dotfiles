# Ollama for local LLMs (Inkling 2 Mini on this 48GB M4 Pro). home-manager
# runs `ollama serve` as a launchd agent on 127.0.0.1:11434; models live in
# ~/.ollama/models, pulled once with `ollama pull inkling-2-mini`.
{
  config,
  perSystem,
  ...
}:
{
  services.ollama = {
    enable = true;
    package = perSystem.self.ollama-bin;
    environmentVariables = {
      # Inkling takes up to 1M tokens, but the KV cache grows with it; 64k
      # fits beside the ~20GB of weights (Ollama's default here would be 32k)
      OLLAMA_CONTEXT_LENGTH = "65536";
      # flash attention lets the KV cache be stored at 8 bits, half the memory
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      # keep the model loaded between requests (default 5m), and never two
      # 20GB models at once
      OLLAMA_KEEP_ALIVE = "30m";
      OLLAMA_MAX_LOADED_MODELS = "1";
      # local only: no Ollama cloud models
      OLLAMA_NO_CLOUD = "1";
    };
  };

  launchd.agents.ollama.config = {
    StandardOutPath = "${config.home.homeDirectory}/Library/Logs/ollama.log";
    StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/ollama.log";
  };
}
