-- -- bootstrap lazy.nvim, LazyVim and your plugins
-- require("config.lazy")
--
--
--
-- vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
--   pattern = "*.txt",
--   callback = function()
--     vim.opt_local.spell = false
--     vim.diagnostic.disable(0)
--   end
-- })
--
-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.txt",
  callback = function()
    vim.opt_local.spell = false

    -- hide diagnostics in txt files
    vim.diagnostic.config({
      virtual_text = false,
      signs = false,
      underline = false,
    })
  end,
})
