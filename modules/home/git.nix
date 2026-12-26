{ pkgs, ... }:

{
  programs.gpg.enable = true;
  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 28800;
    maxCacheTtl = 86400;
    pinentry.package = pkgs.pinentry-qt;
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      features = "decorations";
      line-numbers = true;
      side-by-side = true;
      true-color = "always";
    };
  };

  programs.git = {
    enable = true;
    lfs.enable = true;

    signing = {
      key = "29CC3FC239C43F13";
      signByDefault = true;
    };

    settings = {
      user = {
        name = "MrSandman";
        email = "121260905+mrs4ndman@users.noreply.github.com";
      };

      core = {
        editor = "nvim";
        excludesFile = "~/.config/git/.gitignore";
      };

      init.defaultBranch = "main";
      push.autoSetupRemote = true;
      pull.rebase = true;
      merge.conflictstyle = "diff3";
      diff.colorMoved = "default";
      hub.protocol = "ssh";
    };

    # Preserves your exact conditional identity includes without exposing their contents
    includes = [
      {
        path = "~/.config/git/identities/github.inc";
      }
      {
        condition = "hasconfig:remote.*.url:https://codeberg.org/**";
        path = "~/.config/git/identities/codeberg.inc";
      }
      {
        condition = "hasconfig:remote.*.url:git@codeberg.org:*/**";
        path = "~/.config/git/identities/codeberg.inc";
      }
      {
        condition = "hasconfig:remote.*.url:ssh://git@codeberg.org:*/**";
        path = "~/.config/git/identities/codeberg.inc";
      }
    ];
  };

  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh";
      prompt = "enabled";
    };
  };
}
