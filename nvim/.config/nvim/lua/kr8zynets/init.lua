require("kr8zynets.remap")
require("kr8zynets.set")
require("kr8zynets.packer")

require('nvim-highlight-colors').setup({})

vim.keymap.set('n', '<leader>uc', '<cmd>ColorizerToggle<cr>', { desc = 'Toggle Colorizer (norcalli)' })

vim.opt.clipboard = "unnamedplus"

vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
})

vim.keymap.set('n', '<F9>', ':w | !g++ % -o %:r -lm<CR>', { desc = 'Compilar archivos C++' })

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    local opts = {
      focusable = false,
      close_events = { "CursorMoved", "CursorMovedI", "BufLeave" },
      border = 'rounded',
      source = 'always',
      prefix = ' ',
      scope = 'cursor',
    }
    vim.diagnostic.open_float(nil, opts)
  end
})

vim.o.updatetime = 500

vim.opt.scrolloff = 0
