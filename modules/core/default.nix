{ config, pkgs, ... }:

{
  imports = [
    ./sops.nix
  ];

  environment.variables = {
    EDITOR = "vim";
    VISUAL = "vim";
  };

  programs.command-not-found.enable = false;

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.optimise.automatic = true;

  programs.nh = {
    enable = true;
    flake = "/etc/nixos";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 5";
    };
  };

  time.timeZone = "Europe/Madrid";
  i18n.defaultLocale = "es_ES.UTF-8";
  i18n.extraLocaleSettings = {
    LC_MESSAGES = "en_US.UTF-8";
  };
  console.keyMap = "es";

  networking.networkmanager.enable = true;
  services.resolved.enable = true;
  networking.firewall = {
    enable = true;
  };

  services.openssh = {
    enable = false;
    openFirewall = false;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitEmptyPasswords = "no";
      AllowUsers = [ "dev" ];
      AllowAgentForwarding = false;
      AllowTcpForwarding = "local";
      X11Forwarding = false;
      MaxAuthTries = 3;
      LoginGraceTime = 30;
      LogLevel = "VERBOSE";
    };
  };

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    font-awesome
  ];
  services.gvfs.enable = true;
  services.tailscale = {
    enable = true;
    openFirewall = true;
  };

  virtualisation.docker.enable = true;
  virtualisation.podman.enable = true;
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  programs.nix-ld.enable = true;

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
      fish_vi_key_bindings
    '';
  };

  users.mutableUsers = true;
  users.users.dev = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
      "libvirtd"
      "networkmanager"
      "audio"
      "video"
    ];
    hashedPasswordFile = config.sops.secrets.user_password.path;
    shell = pkgs.fish;
  };

  systemd.tmpfiles.rules = [
    "d /home/dev/.ssh 0700 dev users -"
    "L+ /root/.config/nvim - - - - /home/dev/.config/nvim"
  ];

  environment.systemPackages = with pkgs; [
    git
    gcc
    gnumake
    unzip
    wget
    curl
    ripgrep
    fd
    xclip
    scrot
    btop
    jq
    fzf
    tealdeer
    dnsutils
    netcat-gnu
    sops
    age
    bitwarden-cli
  ];
}
