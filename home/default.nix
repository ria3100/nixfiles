{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./git.nix
    ./shell.nix
    ./ssh.nix
    ./xdg.nix
    ./herdr.nix
    ./herdr-browser.nix
    ./zed.nix
    ./goose.nix
    ./idle-dim.nix
    ./key-taps.nix
  ];

  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
}
