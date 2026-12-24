{lib, meta, pkgs, ...}: {
  imports = [./hardware-configuration.nix ../../modules/common];

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    configurationLimit = 5;
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 10;
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = false;

  time.timeZone = "Europe/Vienna";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_AT.UTF-8";
    LC_IDENTIFICATION = "de_AT.UTF-8";
    LC_MEASUREMENT = "de_AT.UTF-8";
    LC_MONETARY = "de_AT.UTF-8";
    LC_NAME = "de_AT.UTF-8";
    LC_NUMERIC = "de_AT.UTF-8";
    LC_PAPER = "de_AT.UTF-8";
    LC_TELEPHONE = "de_AT.UTF-8";
    LC_TIME = "de_AT.UTF-8";
  };
  console.keyMap = "de";
  services.xserver.xkb.layout = "de";

  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  home-manager.users.${meta.username} = {
    programs.vicinae = {
      enable = true;
      systemd.enable = true;
      settings = {
        favorites = [];
        input_server.enabled = false;
        providers = {
          dictation.enabled = false;
          ai.enabled = false;
          clipboard = {
            enabled = false;
            preferences.monitoring = false;
          };
          snippets = {
            enabled = false;
            preferences.enabled = false;
          };
          core.entrypoints.search-emojis.enabled = false;
          browser-tabs.enabled = false;
          browser-extension.enabled = false;
        };
      };
    };

    xdg.configFile."hypr/hyprland.lua".text = ''
      hl.config({ input = { kb_layout = "de" } })
      hl.bind("SUPER + Space", hl.dsp.exec_cmd("vicinae 'vicinae://launch/applications?toggle=true'"))
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))
      hl.bind("SUPER + Q", hl.dsp.window.close())
    '';
  };

  programs.zsh.enable = true;
  users.users.${meta.username} = {
    isNormalUser = true;
    description = meta.username;
    extraGroups = ["networkmanager" "wheel"];
    shell = pkgs.zsh;
  };
  environment.systemPackages = [pkgs.starship pkgs.eza pkgs.sbctl];
  system.stateVersion = "25.11";
}
