{
  lib,
  osConfig,
  pkgs,
  ...
}:

lib.mkIf osConfig.dotfiles.apps.zed.enable {
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
    ];

    # OpenCode as an external agent over ACP in Zed's agent panel.
    userSettings.agent_servers.OpenCode = {
      type = "custom";
      command = lib.getExe pkgs.opencode;
      args = [ "acp" ];
    };

    # OpenCode Zen/Go as an LLM provider for Zed's native agent, separate from
    # the ACP external agent above. Zed reads the key from the system keychain
    # (Agent Settings -> LLM Providers -> OpenCode) or OPENCODE_API_KEY.
    userSettings.language_models.opencode = {
      show_zen_models = true;
      show_go_models = true;
    };
  };
}
