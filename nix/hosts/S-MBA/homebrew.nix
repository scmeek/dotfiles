{ ... }:

{
  homebrew.masApps = {
    "GoPro Webcam" = 6477835262;
    "NepTunes for Last.fm" = 1006739057;
  };

  homebrew.casks = [
    # Productivity and communication
    {
      name = "brave-browser";
      greedy = false;
    }
    {
      name = "discord";
      greedy = false;
    }
    "element"
    "libreoffice"
    "netnewswire"
    {
      name = "nordvpn";
      greedy = false;
    }
    "projectlibre"
    "tor-browser"
    {
      name = "whatsapp";
      greedy = false;
    }
    {
      name = "zoom";
      greedy = false;
    }

    # Creative tools and publishing
    "blender"
    "gimp"
    "godot"
    "inkscape"
    "mactex"
    "musescore"
    "solidcraft"
    "vlc"

    # Games
    {
      name = "battle-net";
      greedy = false;
    }
    {
      name = "steam";
      greedy = false;
    }

    # Hardware, local services, and other tools
    {
      name = "macfuse";
      greedy = false;
    }
    "ollama-app"
    "openmtp"
    "qflipper"
    "transmission"
    "virtualbox"
    "wacom-tablet"
  ];
}
