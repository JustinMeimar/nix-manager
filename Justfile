
switch-ubik:
    sudo nixos-rebuild switch --flake path:$HOME/nix-manager#zen

switch-zen:
    sudo nixos-rebuild switch --flake path:$HOME/nix-manager#zen

switch-pi:
    sudo nixos-rebuild switch --flake .#pi

switch-bee:
    sudo nixos-rebuild switch --flake path:.#bee

switch-buildmonkey:
    home-manager switch --flake path:.#buildmonkey

alias rebuild-bee := switch-bee
