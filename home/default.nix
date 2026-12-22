{ config, pkgs, ... }:

{
  imports = [
    ./ssh.nix
  ];

  home.stateVersion = "24.11";

  # Dotfiles Link
  home.file.".config/sxhkd/sxhkdrc".source = ./sxhkdrc;
  home.file.".config/bspwm/bspwmrc" = {
    source = ./bspwmrc;
    executable = true;
  };
  home.file.".config/polybar".source = ./polybar;
  home.file.".config/nvim".source = ./nvim;

  # Dark Theme
  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-dark";
      package = pkgs.papirus-icon-theme;
    };
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    gtk4.theme = config.gtk.theme;
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk";
    style.name = "adwaita-dark";
  };

  # Apps configuration
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "jon";
        email = "jon.garmilla.dev@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };
  programs.kitty.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      add_newline = false;
      kubernetes = {
        disabled = false;
      };
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      auto_sync = false;
      search_mode = "fuzzy";
      filter_mode = "global";
      show_preview = true;
      enter_accept = true;
      keymap_mode = "vim-insert";
    };
  };

  programs.vim = {
    enable = true;
    extraConfig = ''
      set number
      set relativenumber
      if executable('rg')
        set grepprg=rg\ --vimgrep\ --smart-case
        set grepformat=%f:%l:%c:%m
      endif

      autocmd QuickFixCmdPost [^l]* cwindow
    '';
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      fish_vi_key_bindings
    '';
  };

  # Pkgs
  home.packages = with pkgs; [
    #Utils
    dmenu
    pavucontrol
    arandr
    xrandr
    feh
    papirus-icon-theme
    picom

    # Development
    vscode
    postman

    # Web & Download
    firefox
    qbittorrent

    # Dir
    mpv
    vlc
    kdePackages.dolphin
  ];
}
