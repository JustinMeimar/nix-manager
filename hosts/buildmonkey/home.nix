{ lib, ... }:

{
  imports = [
    ../../modules/programs/terminal.nix
    ../../modules/programs/nvim/home-manager.nix
    ../../modules/packages/cli.nix
    ../../modules/packages/dev.nix
    ../../modules/packages/network-utils.nix
  ];

  home = {
    username = "justin";
    homeDirectory = "/home/justin";
    stateVersion = "26.05";
    sessionVariables.EDITOR = "nvim";
  };

  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings.user = {
      name = "justinmeimar";
      email = "meimar@ualberta.ca";
    };
  };

  programs.ssh.settings."github.com".IdentityFile = lib.mkForce "~/.ssh/id_ed25519";

  # Ubuntu's login shell also needs the Nix profile for non-interactive SSH commands.
  programs.zsh.envExtra = ''
    if [ -r /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
      . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    fi
  '';

  programs.tmux.extraConfig = ''
    set -g @host-color brightcyan
    set -g @host-label buildmonkey
    set -s set-clipboard external
    bind-key -T copy-mode-vi MouseDragEnd1Pane send-keys -X copy-selection
  '';
}
