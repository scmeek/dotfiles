{
  config,
  dotmatrix-font,
  pkgs,
  ...
}:

{
  imports = [
    ../../darwin/system.nix
    ../../profiles/desktop/darwin-system.nix
    ../../profiles/development/darwin-system.nix
    ../../profiles/development/nxnative-darwin-system.nix
    ../../profiles/gpg/darwin-system.nix
    ./homebrew.nix
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  system = {
    stateVersion = 6;
    primaryUser = "sean";

    activationScripts.postActivation.text = ''
      # Fix sudoers permissions
      if [ -f /etc/sudoers.d/10-nix-darwin-extra-config ]; then
        chmod 0440 /etc/sudoers.d/10-nix-darwin-extra-config
      fi
    '';
  };

  users.users.sean.home = "/Users/sean";
  home-manager.users.sean = ./home.nix;

  fonts.packages =
    let
      openmono = pkgs.stdenvNoCC.mkDerivation rec {
        pname = "openmono";
        version = "1.001";
        src = pkgs.fetchzip {
          url = "https://github.com/anomalyco/openmono/releases/download/v${version}/OpenMono-${version}.zip";
          hash = "sha256-5L4m2udoI+ZI7tLI3MQmxqYR55BJtZJnUBElMD1RwhM=";
        };
        installPhase = ''
          install -Dm644 -t $out/share/fonts/truetype ttf/*.ttf
        '';
      };
    in
    [
      dotmatrix-font.packages.${pkgs.stdenv.hostPlatform.system}.dotmatrix-code
      openmono
    ]
    ++ (with pkgs.nerd-fonts; [
      fira-code
      fira-mono
      hack
      iosevka
      monaspace
      sauce-code-pro
      terminess-ttf
      victor-mono
    ]);

  nix-homebrew = {
    user = "sean";
    autoMigrate = true;
    # Needed for homebrew
    extraEnv.XDG_CONFIG_HOME = config.home-manager.users.sean.xdg.configHome;
  };
}
