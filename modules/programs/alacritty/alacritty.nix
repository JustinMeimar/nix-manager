{ config, lib, pkgs, ...} :
let config = builtins.readFile ./alacritty.toml;
in
{ 
  # todo: figure out why openGL breaks with nix install
  # of alacritty, but not with apt version.
  programs.alacritty = {
    enable = false;
    settings = {
      window = {
        title = "Terminal";
        dimensions = {
          columns = 120;
          lines = 40;
        };  
      };
    }; 
  };

  # manually place alacritty.toml for now
  home.file.".config/alacritty/alacritty.toml".text = config;

  # Keep a small resize frame without bringing back the title bar.
  programs.plasma.configFile."breezerc"."Windeco Exception 0" = {
    Enabled = true;
    ExceptionType = 0; # Match window class, not the changing terminal title.
    ExceptionPattern = "(?i)\\balacritty\\b";
    HideTitleBar = true;
    BorderSize = 2; # Breeze's Tiny border.
    Mask = 16; # Enable the border-size override.
  };
}

