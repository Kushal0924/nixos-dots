# The user account. Feature modules grant their own extra groups (see
# features/virtualization.nix), so this list stays valid on every host.
{
  pkgs,
  userName,
  ...
}:

{
  users.users.${userName} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = [ pkgs.tree ];
  };

  # zsh is the login shell for every user, root included.
  programs.zsh.enable = true;

  # Home Manager's ~/.zshrc extends fpath (Antidote plugins) and runs compinit
  # itself. The global compinit in /etc/zshrc runs earlier with a different
  # fpath, so the two calls invalidate each other's completion dump and rebuild
  # it on every shell. Keep only the Home Manager call.
  programs.zsh.enableGlobalCompInit = false;
}
