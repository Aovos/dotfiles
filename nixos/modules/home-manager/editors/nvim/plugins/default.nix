{ ... }:

{
  imports = [
    ./lsp.nix
    ./formatter.nix
    ./treesitter.nix
    ./completion.nix
    ./telescope.nix
    ./tree.nix
    ./lualine.nix
    ./bufferline.nix
    ./git.nix
    ./cosmetics.nix
  ];
}
