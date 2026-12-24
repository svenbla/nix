{
  config,
  lib,
  pkgs,
  meta,
  ...
}: let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  rebuild =
    if isDarwin
    then "darwin-rebuild"
    else "nixos-rebuild";
  flakeDir = "${config.home.homeDirectory}/.config/nix";
  rebuildnix = pkgs.writeShellScriptBin "rebuildnix" ''
    exec sudo ${rebuild} switch --flake ${lib.escapeShellArg "${flakeDir}#${meta.name}"} "$@"
  '';
  updatenix = pkgs.writeShellScriptBin "updatenix" ''
    set -e
    nix flake update --flake ${lib.escapeShellArg flakeDir}
    ${rebuildnix}/bin/rebuildnix "$@"
    ${lib.optionalString isDarwin ''
      brew update
      brew upgrade
    ''}
  '';
in {
  home.packages = [rebuildnix updatenix];

  programs.zsh = {
    enable = true;
    # Preserve the pre-26.05 location instead of moving Zsh files to XDG.
    dotDir = config.home.homeDirectory;

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "colored-man-pages"
      ];
      # theme = "norm"; # Set your preferred theme
    };

    syntaxHighlighting.enable = true;
    enableCompletion = true;

    shellAliases = {
      cls = "clear";
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      "~" = "cd ~";
      "/" = "cd /";

      lsn = "eza";
      ls = "eza -lah";
      ll = "eza -lh";
      la = "eza -A";
      tree = "eza --tree";

      e = "nvim .";
      n = "nvim";

      gs = "git status";
      ga = "git add";
      grm = "git rm";
      grmrf = "git rm -rf";
      gc = "git commit";
      gp = "git push";
      gl = "git pull";
      gb = "git blame --color-lines";
      gd = "git diff";
    };

    # Custom initialization
    initContent =
      ''
            DISABLE_UNTRACKED_FILES_DIRTY="true"
            HISTSIZE=999999999
            SAVEHIST=999999999

            setopt HIST_EXPIRE_DUPS_FIRST    # Expire duplicate entries first when trimming history.
            eval "$(starship init zsh)"

        export PATH="$PATH:$HOME/.dotnet/tools"

      ''
      + lib.optionalString isDarwin ''
        export ANDROID_HOME="$HOME/Library/Android/sdk" # macOS default
        export PATH="$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
      '';

    plugins = [
      {
        name = "zsh-autosuggestions";
        src = pkgs.fetchFromGitHub {
          owner = "zsh-users";
          repo = "zsh-autosuggestions";
          rev = "v0.4.0";
          sha256 = "0z6i9wjjklb4lvr7zjhbphibsyx51psv50gm07mbb0kj9058j6kc";
        };
      }
      {
        name = "F-Sy-H";
        src = pkgs.fetchFromGitHub {
          owner = "z-shell";
          repo = "F-Sy-H";
          rev = "v1.67";
          sha256 = "zhaXjrNL0amxexbZm4Kr5Y/feq1+2zW0O6eo9iZhmi0=";
        };
      }
    ];
  };
}
