return {
      {
        "rose-pine/neovim",
        name = "rose-pine",
        priority = 1000, -- Recommended for colorschemes
        config = function()
          vim.cmd("colorscheme rose-pine")
        end
      }
    }
