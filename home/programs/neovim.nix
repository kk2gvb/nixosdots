
{ pkgs, pkgs-unstable, inputs, ... }:

let
  p = pkgs-unstable;
  cfg = inputs.nvim-cfg;
in
{
  programs.neovim = {
    enable = true;
    package = p.neovim-unwrapped;

    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    initLua = builtins.readFile "${cfg}/init.lua";

    extraPackages = with p; [
      # LSP
      clang-tools
      pyright
      ruff
      nixd
      lua-language-server
      gopls

      # Formatters
      alejandra
      stylua

      # Search
      ripgrep
      fd
      fzf

      # Git
      git
      lazygit

      # Build tools
      gcc
      gnumake

      # Clipboard and utilities
      wl-clipboard
      curl
      unzip
    ];

    plugins = with p.vimPlugins; [
      # Interface
      catppuccin-nvim
      base16-nvim
      nvim-web-devicons
      lualine-nvim
      which-key-nvim
      tiny-cmdline-nvim
      tiny-glimmer-nvim
      satellite-nvim
      nvim-navic
      snacks-nvim

      # Search and files
      fzf-lua
      oil-nvim
      grug-far-nvim

      # Git
      gitsigns-nvim
      codediff-nvim
      gitlineage-nvim
      diffview-nvim
      plenary-nvim

      # Completion
      blink-cmp
      luasnip
      friendly-snippets

      # Editor
      trouble-nvim
      nvim-autopairs
      vim-illuminate
      multicursor-nvim
      nvim-surround
      yanky-nvim
      nvim-various-textobjs
      nvim-gomove
      treesj
      undotree

      # Treesitter
      nvim-treesitter.withAllGrammars
      nvim-treesitter-textobjects
      render-markdown-nvim

      # AI
      minuet-ai-nvim
    ];
  };

  xdg.configFile."nvim/lua".source = "${cfg}/lua";
  xdg.configFile."nvim/lsp".source = "${cfg}/lsp";
}

