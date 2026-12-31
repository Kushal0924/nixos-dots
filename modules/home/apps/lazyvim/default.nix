# LazyVim comes from the upstream starter (vendored under ./starter). The
# starter is copied into a mutable ~/.config/nvim because lazy.nvim writes
# lazy-lock.json there and Noctalia's lazyvim template regenerates
# colors/noctalia.lua on every palette change.
{
  inputs,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  template = "${inputs.community-templates.outPath}/lazyvim";
in
lib.mkIf osConfig.dotfiles.apps.lazyvim.enable {
  home.activation.lazyvimStarter = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    nvimConfig="$HOME/.config/nvim"
    if [ ! -f "$nvimConfig/init.lua" ]; then
      mkdir -p "$nvimConfig"
      cp -Rn ${./starter}/. "$nvimConfig"/
    fi
    # Nix-store files are read-only, but the LazyVim config must stay mutable
    # for lazy.nvim, Noctalia's template hook and user edits.
    chmod -R u+w "$nvimConfig"
    # Seed LazyVim's state up front: the Noctalia template checks for this
    # file, and the snacks picker extra avoids the dashboard falling back to
    # fzf-lua (which needs a standalone fzf binary).
    if [ ! -f "$nvimConfig/lazyvim.json" ]; then
      printf '{"extras":["lazyvim.plugins.extras.editor.snacks_picker"],"version":8}\n' > "$nvimConfig/lazyvim.json"
    fi
  '';

  programs.noctalia.settings.theme.templates.user.lazyvim =
    lib.mkIf osConfig.dotfiles.desktop.enable
      {
        input_path = "${template}/noctalia.lua";
        output_path = "$XDG_CONFIG_HOME/nvim/colors/noctalia.lua";
        post_hook = "PATH=${lib.makeBinPath [ pkgs.procps ]}:$PATH bash '${template}/apply.sh'";
        requires_path = "$XDG_CONFIG_HOME/nvim/lazyvim.json";
      };
}
