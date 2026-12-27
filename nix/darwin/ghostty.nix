{ pkgs, ... }:

{
  homebrew.casks = [ "ghostty@tip" ];

  home-manager.sharedModules = [
    (
      { ghostty-shaders, ... }:
      {
        xdg.configFile."ghostty/shaders".source = ghostty-shaders;
        xdg.configFile."ghostty/mnoise.glsl".source = pkgs.runCommand "mnoise.glsl" { } ''
          substitute ${ghostty-shaders}/mnoise.glsl $out --replace-fail "ghosttyCol.rgb +" "ghosttyCol.rgb + 0.375 *"
        '';
      }
    )
    {
      programs.ghostty = {
        enable = true;
        package = null;
        enableZshIntegration = false;
        settings = {
          background = "#0D1B2A";
          background-opacity = 0.96;
          confirm-close-surface = false;
          custom-shader = "~/.config/ghostty/mnoise.glsl";
          font-family = "MonaspiceNe Nerd Font";
          font-family-italic = "MonaspiceRn Nerd Font";
          font-size = 14.5;
          font-style = "ExtraLight";
          font-style-italic = "Light";
          font-family-bold-italic = "MonaspiceXe Nerd Font";
          font-style-bold-italic = "Light";
          command = "/bin/sh -lc 'if command -v tmux >/dev/null 2>&1; then exec tmux new-session -A -s main; else exec zsh -l; fi'";
          macos-titlebar-style = "hidden";
          macos-window-shadow = false;
          shell-integration-features = "ssh-env,ssh-terminfo";
          window-padding-x = 2;
          window-padding-y = 0;
        };
      };

      # Inside tmux, SSH should keep sending tmux's TERM rather than xterm-ghostty.
      programs.zsh.initContent = ''
        if [[ -z $TMUX && -r "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration ]]; then
          source "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration
        fi
      '';
    }
  ];
}
