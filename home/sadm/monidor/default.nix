{ pkgs, nhModules, ... }:

{
  imports = [ "${nhModules}/core" ];

  # Ubuntu, not NixOS: sets up the environment pieces NixOS would normally
  # provide (XDG data dirs, locale archive, etc.) for Nix-installed programs.
  targets.genericLinux.enable = true;

  # p10k needs Nerd Font symbols; Home Manager installs them for fontconfig.
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.symbols-only
    vlc
    handbrake
    firefox
  ];

  home.stateVersion = "26.11";   # set once; do not bump on upgrades
}
