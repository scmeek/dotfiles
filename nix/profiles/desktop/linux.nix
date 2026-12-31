{ pkgs, ... }:

{
  imports = [ ./ghostty.nix ];

  programs.ghostty.settings = {
    # Points are a third larger on Linux, so 11 is close to 14.5 on macOS.
    font-size = 11;
    gtk-titlebar = false;
  };

  home.packages = [ pkgs.nerd-fonts.monaspace ];
  fonts.fontconfig.enable = true;
}
