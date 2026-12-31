{ ... }:

{
  imports = [
    ../../home
    ../../profiles/desktop/linux.nix
    ../../profiles/development
  ];

  dotfiles.opencode.providers = [ "claude-agent" ];
}
