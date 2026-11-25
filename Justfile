
switch-ubik:
    sudo nixos-rebuild switch --flake path:.#ubik

switch-zen:
    sudo nixos-rebuild switch --flake path:.#zen

switch-pi:
    sudo nixos-rebuild switch --flake .#pi

switch-bee:
    sudo nixos-rebuild switch --flake path:.#bee

switch-buildmonkey:
    home-manager switch --flake path:.#buildmonkey

alias rebuild-bee := switch-bee
