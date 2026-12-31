{ ... }:

{
  homebrew.casks = [ "ghostty@tip" ];

  home-manager.sharedModules = [
    ../profiles/desktop/ghostty.nix
    {
      programs.ghostty = {
        package = null;
        settings = {
          font-size = 14.5;
          macos-titlebar-style = "hidden";
          macos-window-shadow = false;
        };
      };
    }
  ];
}
