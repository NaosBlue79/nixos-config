{ inputs, ... }:
{
  imports = [ inputs.hermes-agent.homeManagerModules.default ];

  programs.hermes-agent.enable = true;

  services.hermes-agent = {
    enable = true;
    gateway.enable = true;

  settings = {
    model = {
      provider = "custom";
      base_url = "http://127.0.0.1:8080/v1";
      default  = "qwen3-4b";
      api_key  = "local";          # placeholder — llama-server ignores it
      context_length = 32768;      # must match your -c 65536, and ≥64k for Hermes
      };
    webapp = {
      enabled = true;
      host = "127.0.0.1";
      port = 9119;
      };
    providers.llama-local = {
      name = "llama.cpp local";
      base_url = "http://127.0.0.1:8080/v1";
      api_key = "local";
      transport = "openai_chat";
      api_mode = "chat_completions";
      default_model = "qwen3-4b";
      context_length = 32768;
      };
    };  
  };
}
