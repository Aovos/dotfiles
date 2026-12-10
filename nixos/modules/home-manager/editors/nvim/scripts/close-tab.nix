{ ... }:

{
  programs.neovim.initLua = ''
    package.preload["scripts.close_tab"] = function()
      return function()
        if vim.bo.buftype == "terminal" then
          vim.cmd("bd!")
        else
          local current_buf = vim.api.nvim_get_current_buf()
          local listed_buffers = vim.fn.getbufinfo({ buflisted = 1 })

          if #listed_buffers > 1 then
            vim.cmd("BufferLineCycleNext")
            vim.cmd("bd! " .. current_buf)
          else
            vim.cmd("enew")
            vim.cmd("bd! " .. current_buf)
          end
        end
      end
    end
  '';
}
