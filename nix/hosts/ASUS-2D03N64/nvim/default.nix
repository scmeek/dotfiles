{ lib, pkgs, ... }:

{
  home.sessionVariables.NVIM_ENABLE_COPILOT = "0";

  programs.neovim.extraPackages = [ pkgs.black ];

  # Host specs require the profile spec from lua/config and modify it.
  xdg.configFile = {
    "nvim/lua/config/atlas.lua".source = ../../../profiles/development/nvim/lua/plugins/atlas.lua;
    "nvim/lua/plugins/atlas.lua".source = lib.mkForce ./plugins/atlas.lua;
    "nvim/lua/config/conform-development.lua".source =
      ../../../profiles/development/nvim/lua/plugins/conform-development.lua;
    "nvim/lua/plugins/conform-development.lua".source = lib.mkForce ./plugins/conform-development.lua;
    "nvim/lua/config/obsidian.lua".source = ../../../profiles/notes/nvim/lua/plugins/obsidian.lua;
    "nvim/lua/plugins/obsidian.lua".source = lib.mkForce ./plugins/obsidian.lua;
  };
}
