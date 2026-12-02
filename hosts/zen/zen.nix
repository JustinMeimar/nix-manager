{ config, pkgs, ... }:

{
  imports = [
    ../../modules/programs/default.nix
    ../../modules/packages/default.nix
  ];
  
  home = {
    username = "justin";
    homeDirectory = "/home/justin";
    stateVersion = "24.05";
    packages = [ pkgs.libnotify ];
  };
 
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.git = {
    enable = true;
    signing.format = null;
    settings = {
      user = {
        name = "justinmeimar";
        email = "meimar@ualberta.ca";
      };
      core.editor = "vim";
      merge.conflictstyle = "zdiff3";
    };
  };

  programs.delta.enable = false;

  # lean4 is ~3 GiB, so only zen gets it
  programs.nixvim.plugins.lean = {
    enable = true;
    settings.mappings = true;
  };

  programs.plasma = {
    enable = true;
    overrideConfig = false;
    configFile."kdeglobals"."General" = {
      TerminalApplication = "alacritty";
      TerminalService = "Alacritty.desktop";
    };
    panels = [
      {
        location = "bottom";
        widgets = [
          "org.kde.plasma.kickoff"
          "org.kde.plasma.pager"
          {
            iconTasks = {
              launchers = [
                "applications:bitwarden.desktop"
                "applications:obsidian.desktop"
                "applications:firefox.desktop"
                "applications:zotero.desktop"
                "applications:systemsettings.desktop"
                "applications:discord.desktop"
              ];
            };
          }
          "org.kde.plasma.marginsseparator"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
          "org.kde.plasma.showdesktop"
        ];
      }
    ];
  };

  programs.home-manager.enable = true;
  programs.tmux.extraConfig = ''
    set -g @host-color brightblue
    set -g @host-label zen
  '';
}
