{ config, lib, pkgs, modulesPath, ... }: {
  
  imports = [
    ./hardware-configuration.nix
    ./user-environment.nix
    ../../modules/services/default.nix
    ./web-services
  ];
 
  sops = {
    age.keyFile = "/home/justin/.secrets/nix.age";
    defaultSopsFile = ./secrets.yaml.enc;
    secrets = {
      cloudflare-bee-hole-tunnel-token = {
        mode = "0600";
      };
      cloudflare-dydns-token = {
        mode = "0600";
      };
      github-zen = {
        path = "/home/justin/.ssh/github-zen";
        owner = "justin";
        mode = "0600";
      };
      signal-number = {
        mode = "0600";
      };
    };
  };
  
  services.nfs.server = {
    enable = true;
    exports = ''
      /srv/recovery 192.168.1.0/24(rw,sync,no_subtree_check)
    '';
  };

  services.cloudflared-bee.enable = true;
  services.ironclaw.enable = false;

  # Basic system settings
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  networking.hostName = "bee";
  time.timeZone = "America/Denver";
  system.stateVersion = "25.05";

  networking.networkmanager.enable = true;

  # Essential packages
  environment.systemPackages = with pkgs; [
    vim
    git
    cloudflared
    python3
    git
    fastfetch
    signal-cli
  ];

  programs.nix-ld.enable = true;
  
  # Users
  users.users.admin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "changeme";
  };

  users.users.justin = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
    ];
    shell = pkgs.zsh;
    # ~/.ssh/justin-bee on zen
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDw5DiSt0QWxmfAVqOMRpnCzcoPtvrB+5EBukKI+R9EH meimar@ualberta.ca"
    ];
  };

  programs.zsh.enable = true;

  # SSH service
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.beefarm = {
    enable = true;
    domain = "justinmeimar.com";
  };
  
  virtualisation.docker = {
    enable = true;
    enableOnBoot = false; # socket-activated on first use
  };

  # Firewall
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 2049 ];
  };

  # Boot configuration
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # LUKS auto-unlock
  boot.initrd.secrets = {
    "/etc/secrets/luks-keyfile" = "/etc/secrets/luks-keyfile";
  };
  boot.initrd.luks.devices."nixos-enc" = {
    device = "/dev/disk/by-uuid/0ea8a345-3261-40f1-8923-e8ca345f8a0b";
    keyFile = "/etc/secrets/luks-keyfile";
  };
}
