{
  config,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  paletteCircles = lib.concatMapStringsSep " " (i: "{#38;5;${toString i}}●{#}") (lib.range 0 15);

  baseSettings = {
    logo = {
      # Keep the logo in the terminal's default foreground color so it
      # follows light/dark themes instead of Noctalia's accent palette.
      type = "file-raw";
      source = "~/.config/fastfetch/logo/logo.txt";
      height = 12;
      # The 17-row logo lines up with the 17-row info panel (which starts
      # after the leading break module) when offset by one top row.
      padding = {
        top = 1;
        right = 4;
        left = 4;
      };
    };
    display = {
      separator = "  ";
      color = "white";
    };
    modules = [
      "break"
      {
        type = "custom";
        key = "╭─────────────────────────────────────────╮";
      }
      {
        type = "custom";
        key = "│                                         │";
      }
      {
        type = "os";
        key = "│  OS           ";
        format = "{pretty-name>22}  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  Kernel       ";
        text = "uname -r | cut -d '-' -f1";
        format = "{>22}  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  Uptime       ";
        # procps' uptime lacks -p on NixOS, so format /proc/uptime directly.
        text = ''awk '{s=int($1); d=int(s/86400); h=int((s%86400)/3600); m=int((s%3600)/60); out=""; if (d>0) out=out d "d, "; if (h>0) out=out h "h, "; print out m "m"}' /proc/uptime'';
        format = "{>22}  {#keys}│{#}";
      }
      {
        type = "shell";
        key = "│  Shell        ";
        format = "{pretty-name>22}  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  WM           ";
        text = "echo $XDG_CURRENT_DESKTOP";
        format = "{>22}  {#keys}│{#}";
      }
      {
        key = "│  OS Age                      ";
        type = "disk";
        folders = "/";
        format = "{days} days  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  Ram          ";
        text = "free -m | awk 'NR==2{printf \"%.2f / %.2f GiB\",$3/1024,$2/1024}'";
        format = "{>22}  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  CPU          ";
        text = "lscpu | grep 'Model name' | sed -E 's/.*(i[0-9]-[0-9A-Za-z]+).*/\\1/'";
        format = "{>22}  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  Disk         ";
        text = "df -h --output=size,used,fstype / | awk 'NR==2 {gsub(/G/,\"\",$1); gsub(/G/,\"\",$2); print $2 \" / \" $1 \" GiB - \" $3}'";
        format = "{>22}  {#keys}│{#}";
      }
      {
        type = "packages";
        key = "│  Packages     ";
        format = "{all>22}  {#keys}│{#}";
      }
      {
        type = "command";
        key = "│  Owner        ";
        text = "echo $USER | tr '[:lower:]' '[:upper:]'";
        format = "{>22}  {#keys}│{#}";
      }
      {
        type = "custom";
        key = "│                                         │";
      }
      {
        type = "custom";
        key = " ";
        format = "{#keys}│{#}     ${paletteCircles}     {#keys}│{#}";
      }
      {
        type = "custom";
        key = "╰─────────────────────────────────────────╯";
      }
      "break"
    ];
  };

  baseConfig = pkgs.writeText "fastfetch-config-base.json" (builtins.toJSON baseSettings);
in
lib.mkIf osConfig.dotfiles.apps.fastfetch.enable {
  programs.fastfetch.enable = true;

  home = {
    # Ship the logo from the dotfiles assets at the path the config expects.
    file.".config/fastfetch/logo/logo.txt".source = ../../../assets/logo.txt;

    # Noctalia's fastfetch template hook merges palette colors into
    # config.jsonc with jq, so the hook needs jq on PATH.
    packages = [ pkgs.jq ];

    # Noctalia's fastfetch template rewrites config.jsonc in place, so keep
    # it a writable file instead of a Home Manager store symlink. Seed it
    # with the current rendered template colors when available.
    activation.fastfetchConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      configDir="${config.xdg.configHome}/fastfetch"
      configFile="$configDir/config.jsonc"
      themeFile="$configDir/themes/noctalia.jsonc"
      mkdir -p "$configDir"
      tmp="$(mktemp)"
      if [ -f "$themeFile" ]; then
        ${pkgs.jq}/bin/jq -s '.[0] * .[1]' ${baseConfig} "$themeFile" > "$tmp"
      else
        cat ${baseConfig} > "$tmp"
      fi
      rm -f "$configFile"
      install -m 0644 "$tmp" "$configFile"
      rm -f "$tmp"
    '';
  };
}
