{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Gruvbox rainbow base using the pastel powerline color references, with
  # palette colors coming from the `noctalia` palette written by Noctalia to
  # ~/.cache/noctalia/starship-palette.toml.
  # Segment text uses `fg:base` (the terminal background color) because the
  # pastel palette colors are used as backgrounds; `text` is the terminal
  # foreground and washes out on them in dark themes.
  starshipBase = pkgs.writeText "starship-base.toml" ''
    "$schema" = "https://starship.rs/config-schema.json"

    format = """
    [](fg:mauve)\
    $os\
    $username\
    [](bg:red fg:mauve)\
    $directory\
    [](fg:red bg:peach)\
    $git_branch\
    $git_status\
    [](fg:peach bg:sky)\
    $c\
    $cpp\
    $rust\
    $golang\
    $nodejs\
    $bun\
    $php\
    $java\
    $kotlin\
    $haskell\
    $python\
    $elixir\
    $elm\
    $gradle\
    $julia\
    $maven\
    $nim\
    $scala\
    [](fg:sky bg:teal)\
    $docker_context\
    $conda\
    $pixi\
    [](fg:teal bg:blue)\
    $time\
    [ ](fg:blue)\
    $line_break$character"""

    palette = "noctalia"
    add_newline = false

    [os]
    disabled = false
    style = "bg:mauve fg:base"

    [os.symbols]
    Windows = "󰍲 "
    Ubuntu = "󰕈 "
    SUSE = " "
    Raspbian = "󰐿 "
    Mint = "󰣭 "
    Macos = "󰀵 "
    Manjaro = " "
    NixOS = " "
    Linux = "󰌽 "
    Gentoo = "󰣨 "
    Fedora = "󰣛 "
    Alpine = " "
    Amazon = " "
    Android = " "
    AOSC = " "
    Arch = "󰣇 "
    Artix = "󰣇 "
    EndeavourOS = " "
    CentOS = " "
    Debian = "󰣚 "
    Redhat = "󱄛 "
    RedHatEnterprise = "󱄛 "
    Pop = " "

    [username]
    show_always = true
    style_user = "bg:mauve fg:base"
    style_root = "bg:mauve fg:base"
    format = '[$user ]($style)'

    [directory]
    style = "fg:base bg:red"
    format = "[ $path ]($style)"
    truncation_length = 3
    truncation_symbol = "…/"

    [directory.substitutions]
    "Documents" = "󰈙 "
    "Downloads" = " "
    "Music" = "󰝚 "
    "Pictures" = " "
    "Developer" = "󰲋 "

    [git_branch]
    symbol = ""
    style = "bg:peach"
    format = '[[ $symbol $branch ](fg:base bg:peach)]($style)'

    [git_status]
    style = "bg:peach"
    format = '[[($all_status$ahead_behind )](fg:base bg:peach)]($style)'

    [c]
    symbol = " "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [cpp]
    symbol = " "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [rust]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [golang]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [nodejs]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [bun]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [php]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [java]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [kotlin]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [haskell]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [python]
    symbol = ""
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [elixir]
    symbol = " "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [elm]
    symbol = " "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [gradle]
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [julia]
    symbol = " "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [maven]
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [nim]
    symbol = "󰆥 "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [scala]
    symbol = " "
    style = "bg:sky"
    format = '[[ $symbol( $version) ](fg:base bg:sky)]($style)'

    [jj_bookmark]
    symbol = ""
    style = "bg:peach"
    format = '[[ $symbol $bookmark(@$remote)$diverged( \\(+$overflow_count others\\)) ](fg:base bg:peach)]($style)'

    [jj_status]
    style = "bg:peach"
    format = '[[($all )](fg:base bg:peach)]($style)'

    [docker_context]
    symbol = ""
    style = "bg:teal"
    format = '[[ $symbol( $context) ](fg:base bg:teal)]($style)'

    [conda]
    style = "bg:teal"
    format = '[[ $symbol( $environment) ](fg:base bg:teal)]($style)'

    [pixi]
    style = "bg:teal"
    format = '[[ $symbol( $version)( $environment) ](fg:base bg:teal)]($style)'

    [time]
    disabled = false
    time_format = "%R"
    style = "bg:blue"
    format = '[[  $time ](fg:base bg:blue)]($style)'

    [line_break]
    disabled = false

    [character]
    disabled = false
    success_symbol = '[](bold fg:green)'
    error_symbol = '[](bold fg:red)'
    vimcmd_symbol = '[](bold fg:green)'
    vimcmd_replace_one_symbol = '[](bold fg:mauve)'
    vimcmd_replace_symbol = '[](bold fg:mauve)'
    vimcmd_visual_symbol = '[](bold fg:yellow)'
  '';

  # Used only before Noctalia has rendered its palette cache.
  starshipFallbackPalette = pkgs.writeText "starship-fallback-palette.toml" ''
    [palettes.noctalia]
    blue = "#5a88be"
    red = "#ce6b70"
    green = "#5e9e83"
    yellow = "#b9853f"
    mauve = "#bc739b"
    peach = "#c98a3e"
    teal = "#4e9cb2"
    sky = "#4fb3c7"
    text = "#3e3833"
    base = "#f6ece1"
  '';
in
{
  programs.bat.enable = true;

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fd.enable = true;
  programs.ripgrep.enable = true;

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    # Replace `cd` with zoxide's cd-compatible implementation.
    options = [ "--cmd cd" ];
  };

  programs.zellij = {
    enable = true;
    settings.theme = "noctalia";
  };

  programs.starship.enable = true;

  # Noctalia's starship template rewrites the palette block in starship.toml
  # in place, so the config must remain a writable file rather than a
  # Home Manager store symlink.
  home.activation.starshipConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    starshipConfig="${config.xdg.configHome}/starship.toml"
    paletteFile="${config.xdg.cacheHome}/noctalia/starship-palette.toml"
    if [ -f "$paletteFile" ]; then
      palette="$paletteFile"
    else
      palette="${starshipFallbackPalette}"
    fi
    tmp="$(mktemp)"
    cat ${starshipBase} > "$tmp"
    printf '\n# >>> NOCTALIA STARSHIP PALETTE >>>\n' >> "$tmp"
    cat "$palette" >> "$tmp"
    printf '\n# <<< NOCTALIA STARSHIP PALETTE <<<\n' >> "$tmp"
    mkdir -p "$(dirname "$starshipConfig")"
    install -m 0644 "$tmp" "$starshipConfig"
    rm -f "$tmp"
  '';

  programs.zsh = {
    enable = true;
    enableCompletion = true;

    antidote = {
      enable = true;
      useFriendlyNames = true;
      plugins = [
        "zsh-users/zsh-autosuggestions"
        "zsh-users/zsh-completions"
        "zsh-users/zsh-history-substring-search"
        "Aloxaf/fzf-tab"
        # Syntax highlighting must be loaded last.
        "zsh-users/zsh-syntax-highlighting"
      ];
    };

    history = {
      ignoreDups = true;
      ignoreSpace = true;
      share = true;
    };

    shellAliases = {
      cat = "bat --paging=never";
      find = "fd";
      grep = "rg";
    };

    initContent = ''
      eval "$(fnm env --use-on-cd --shell zsh)"
      source ${pkgs.grc}/etc/grc.zsh

      # Noctalia's fzf template writes palette-matched FZF_DEFAULT_OPTS here;
      # sourced after the fzf integration sets its own defaults.
      if [[ -r "${config.xdg.configHome}/fzf/themes/noctalia.sh" ]]; then
        source "${config.xdg.configHome}/fzf/themes/noctalia.sh"
      fi
      # So `nh os switch` needs no flake argument on this machine.
      export NH_OS_FLAKE="$HOME/.dotfiles#infinix"

      # History substring search with the arrow keys.
      bindkey '^[[A' history-substring-search-up
      bindkey '^[[B' history-substring-search-down

      # Fish-like directory path suggestions: fall back to completion-based
      # suggestions when history doesn't match (e.g. `cd /usr/l` suggests local).
      ZSH_AUTOSUGGEST_STRATEGY=(history completion)

      fastfetch
    '';
  };
}
