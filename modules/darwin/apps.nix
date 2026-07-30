{
  pkgs,
  inputs,
  ...
}: let
  unstable = import inputs.nixpkgs-unstable {
    system = pkgs.system;
    config.allowUnfree = true;
  };
in {
  environment.systemPackages = with pkgs; [
    obsidian
    ripgrep
    nodejs_22
    zoxide
    nmap
    iperf
    ookla-speedtest
    gh
    gobuster
    netcat-gnu
    eza
    starship
    nil
    alejandra
    jellyfin-ffmpeg
    direnv
    python312
    python312Packages.pip
    python312Packages.cmake
    pkg-config
    qemu
    dotnetCorePackages.sdk_9_0-bin
    cyberduck
    typst
    bruno
    colima
    ghostty-bin
    unstable.chatgpt
  ];

  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      # nix-darwin 26.05 still maps `zap` to Homebrew Bundle's removed
      # `--force-cleanup` flag. These are the current equivalent flags.
      cleanup = "none";
      extraFlags = [
        "--cleanup"
        "--zap"
      ];
    };

    taps = [
      "homebrew/services"
      {
        name = "deskflow/homebrew-tap";
        trusted = true;
      }
    ];

    # `brew install`
    brews = [
      # "aria2"  # download tool
      "watchman"
    ];

    # `brew install --cask`
    casks = [
      "affinity-photo"
      "affinity-designer"
      "affinity-publisher"
      # "anydesk"
      # "affinity-photo@1"
      # "audacity "
      # "angry-ip-scanner"
      # "affinity-designer@1"
      # "binary-ninja-free"
      # "burp-suit"
      # "balenaetcher"
      "claude"
      # "chrome-remote-desktop-host"
      # "cleanmymac"
      "deskflow/homebrew-tap/deskflow"
      # "docker-desktop"
      # "datagrip"
      # "figma"
      #"ghostty"
      # "google-chrome"
      # "iterm2"
      # "intellij-idea"
      "karabiner-elements"
      # "maccy"
      "notion"
      # "numi"
      # "qflipper"
      # "qbittorrent"
      # "rectangle"
      # "sonic-visualiser"
      # "sublime-text"
      # "spotify"
      # "visual-studio-code"
      # "windscribe"
      # "webstorm"
      # "wireshark"
    ];

    /*
      masApps = {
      Xcode = 497799835;
      GoodNotes = 1444383602;
      Excel = 462058435;
      Word = 462054704;
      PowerPoint = 462062816;
      ParallelsDesktop = 1085114709;
      KeyNote = 409183694;
      WireGuard = 1451685025;
      Parcel = 639968404;
    };
    */
  };
}
