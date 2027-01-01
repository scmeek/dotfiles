{ pkgs, zen-browser, ... }:

{
  imports = [
    ../../home
    ../../profiles/desktop/linux.nix
    ../../profiles/development
  ];

  dotfiles.opencode.providers = [ "claude-agent" ];

  home.packages = [ zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default ];
}
