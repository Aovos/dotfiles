{ lib, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = false;
    viAlias = true;
    vimAlias = true;

    withRuby = false;
    withPython3 = false;

    initLua = lib.mkBefore ''
      vim.g.mapleader = " "
      vim.g.maplocalleader = " "
    '';

    extraPackages = with pkgs; [
      ripgrep
      fd
    ];
  };

  imports = [
    ./scripts
    ./plugins
    ./options.nix
    ./appearance.nix
    ./shortcuts.nix
  ];
}
