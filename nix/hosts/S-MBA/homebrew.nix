{ ... }:

{
  homebrew.masApps = {
    "GoPro Webcam" = 6477835262;
    "NepTunes for Last.fm" = 1006739057;
  };

  homebrew.casks = [
    # Productivity and communication
    "brave-browser"
    "discord"
    "element"
    "libreoffice"
    "netnewswire"
    "nordvpn"
    "projectlibre"
    "tor-browser"
    "whatsapp"
    "zoom"

    # Creative tools and publishing
    "blender"
    "gimp"
    "godot"
    "inkscape"
    "mactex"
    "musescore"
    "vlc"

    # Games
    "battle-net"
    "steam"

    # Hardware, local services, and other tools
    "macfuse"
    "ollama-app"
    "openmtp"
    "qflipper"
    "transmission"
    "virtualbox"
  ];
}
