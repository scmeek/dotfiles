{ ... }:

{
  homebrew.masApps.Xcode = 497799835;

  homebrew.casks = [
    "dbeaver-community"
    "fork"
    {
      name = "orbstack";
      greedy = false;
    }
  ];
}
