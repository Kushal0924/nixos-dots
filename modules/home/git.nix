# Git and the GitHub CLI.
#
# `programs.gh.gitCredentialHelper` writes its helper through
# `programs.git.settings`, so git must be enabled for the helper to
# actually land in ~/.config/git/config.
{
  programs.git.enable = true;

  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };
}
