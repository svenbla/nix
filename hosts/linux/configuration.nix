{lib, meta, pkgs, ...}: {
  imports = [./hardware-configuration.nix ../../modules/common];

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    configurationLimit = 3;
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
