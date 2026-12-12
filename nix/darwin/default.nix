{ pkgs, ... }:

{
  imports = [
    ./halloy.nix
    ./keybindings.nix
    ./shell.nix
    ./yazi.nix
  ];

  home.packages = [
    pkgs.darwin.trash
  ];
}
