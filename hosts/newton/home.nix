{ inputs, outputs, pkgs, ... }:

{
  imports = [
    ../../home-manager/common.nix
    ../../home-manager/environment.nix
    ../../home-manager/programs/git
    ../../home-manager/programs/neovim/minimal.nix
    ../../home-manager/programs/starship
    ../../home-manager/programs/vim
    ../../home-manager/programs/zsh
  ];

  home = {
    username = "jon";
    homeDirectory = "/home/jon";

    packages = with pkgs; [
      cachix
      docker-compose
      glow        # markdown viewer
      hexyl       # hex viewer
      lazydocker  # docker/container TUI
      whois
    ];

    stateVersion = "25.11";
  };

  programs.nix-index.enableZshIntegration = true;

  # Art-only: index /media/music as-is, never move/rename/retag files.
  programs.beets = {
    enable = true;
    settings = {
      directory = "/media/music";
      import = {
        copy = false;
        move = false;
        write = false;
        autotag = false;
        resume = false;
      };
      plugins = ["fetchart" "hook"];
      # fetchart writes covers 0600 (tempfile); navidrome runs as its own user.
      hook.hooks = [
        {
          event = "art_set";
          command = "chmod 644 {album.artpath}";
        }
      ];
      fetchart = {
        auto = false; # as-is imports only look locally anyway; run `beet fetchart`
        cautious = true;
        sources = ["filesystem" "coverart" "itunes" "albumart" "amazon"];
      };
      art_filename = "cover";
    };
  };

  programs.eza = {
    enable = true;
    git = true;
    icons = "auto";
  };

  services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 60 * 60 * 4;
    enableSshSupport = true;
  };
}
