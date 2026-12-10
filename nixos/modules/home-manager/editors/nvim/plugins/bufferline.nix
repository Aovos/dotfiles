{ pkgs, ... }:

{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    nvim-web-devicons
    {
      plugin = bufferline-nvim;
      type = "lua";
      config = ''
        require("bufferline").setup({
          options = {
            mode = "buffers",
            show_buffer_close_icons = false,
            show_close_icon = false,
            diagnostics = "nvim_lsp",

            right_mouse_command = function() end,
            middle_mouse_command = function() end,

            separator_style = { " ", " " },

            indicator = {
              style = "none",
            },

            offsets = {
              {
                filetype = "neo-tree",
                text = "",
                text_align = "center",
                separator = false,
              },
            },
          },
        })

        vim.api.nvim_create_autocmd("ColorScheme", {
          group = vim.api.nvim_create_augroup("UserBufferlineAppearance", { clear = true }),
          callback = function()
            local native_groups = {
              "TabLine",
              "TabLineFill",
              "TabLineSel",
            }

            for _, group in ipairs(native_groups) do
              vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE", nocombine = true })
            end

            local plugin_groups = {
              "BufferLineFill",
              "BufferLineBackground",
              "BufferLineTab",
              "BufferLineTabSelected",
              "BufferLineSeparator",
              "BufferLineSeparatorVisible",
              "BufferLineSeparatorSelected",
              "BufferLineOffset",
            }

            for _, group in ipairs(plugin_groups) do
              vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE", nocombine = true })
            end

            vim.api.nvim_set_hl(0, "BufferLineBufferSelected", { fg = "#ffffff", bg = "NONE", bold = true, nocombine = true })
            vim.api.nvim_set_hl(0, "BufferLineBufferVisible",  { fg = "#666666", bg = "NONE", nocombine = true })
            vim.api.nvim_set_hl(0, "BufferLineBackground",     { fg = "#666666", bg = "NONE", nocombine = true })
          end,
        })

        vim.cmd("doautocmd ColorScheme")
      '';
    }
  ];
}
