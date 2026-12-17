-- Automatically generated packer.nvim plugin loader code

if vim.api.nvim_call_function('has', {'nvim-0.5'}) ~= 1 then
  vim.api.nvim_command('echohl WarningMsg | echom "Invalid Neovim version for packer.nvim! | echohl None"')
  return
end

vim.api.nvim_command('packadd packer.nvim')

local no_errors, error_msg = pcall(function()

_G._packer = _G._packer or {}
_G._packer.inside_compile = true

local time
local profile_info
local should_profile = false
if should_profile then
  local hrtime = vim.loop.hrtime
  profile_info = {}
  time = function(chunk, start)
    if start then
      profile_info[chunk] = hrtime()
    else
      profile_info[chunk] = (hrtime() - profile_info[chunk]) / 1e6
    end
  end
else
  time = function(chunk, start) end
end

local function save_profiles(threshold)
  local sorted_times = {}
  for chunk_name, time_taken in pairs(profile_info) do
    sorted_times[#sorted_times + 1] = {chunk_name, time_taken}
  end
  table.sort(sorted_times, function(a, b) return a[2] > b[2] end)
  local results = {}
  for i, elem in ipairs(sorted_times) do
    if not threshold or threshold and elem[2] > threshold then
      results[i] = elem[1] .. ' took ' .. elem[2] .. 'ms'
    end
  end
  if threshold then
    table.insert(results, '(Only showing plugins that took longer than ' .. threshold .. ' ms ' .. 'to load)')
  end

  _G._packer.profile_output = results
end

time([[Luarocks path setup]], true)
local package_path_str = "/home/kr8zy/.cache/nvim/packer_hererocks/2.1.1795119671/share/lua/5.1/?.lua;/home/kr8zy/.cache/nvim/packer_hererocks/2.1.1795119671/share/lua/5.1/?/init.lua;/home/kr8zy/.cache/nvim/packer_hererocks/2.1.1795119671/lib/luarocks/rocks-5.1/?.lua;/home/kr8zy/.cache/nvim/packer_hererocks/2.1.1795119671/lib/luarocks/rocks-5.1/?/init.lua"
local install_cpath_pattern = "/home/kr8zy/.cache/nvim/packer_hererocks/2.1.1795119671/lib/lua/5.1/?.so"
if not string.find(package.path, package_path_str, 1, true) then
  package.path = package.path .. ';' .. package_path_str
end

if not string.find(package.cpath, install_cpath_pattern, 1, true) then
  package.cpath = package.cpath .. ';' .. install_cpath_pattern
end

time([[Luarocks path setup]], false)
time([[try_loadstring definition]], true)
local function try_loadstring(s, component, name)
  local success, result = pcall(loadstring(s), name, _G.packer_plugins[name])
  if not success then
    vim.schedule(function()
      vim.api.nvim_notify('packer.nvim: Error running ' .. component .. ' for ' .. name .. ': ' .. result, vim.log.levels.ERROR, {})
    end)
  end
  return result
end

time([[try_loadstring definition]], false)
time([[Defining packer_plugins]], true)
_G.packer_plugins = {
  LuaSnip = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/LuaSnip",
    url = "https://github.com/L3MON4D3/LuaSnip"
  },
  ["cmp-buffer"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/cmp-buffer",
    url = "https://github.com/hrsh7th/cmp-buffer"
  },
  ["cmp-nvim-lsp"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/cmp-nvim-lsp",
    url = "https://github.com/hrsh7th/cmp-nvim-lsp"
  },
  ["cmp-nvim-lua"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/cmp-nvim-lua",
    url = "https://github.com/hrsh7th/cmp-nvim-lua"
  },
  ["cmp-path"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/cmp-path",
    url = "https://github.com/hrsh7th/cmp-path"
  },
  cmp_luasnip = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/cmp_luasnip",
    url = "https://github.com/saadparwaiz1/cmp_luasnip"
  },
  ["codecompanion.nvim"] = {
    commands = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    config = { "\27LJ\2\nŒ\2\0\0\6\0\r\0\0156\0\0\0'\2\1\0B\0\2\0029\0\2\0'\2\3\0005\3\5\0005\4\4\0=\4\6\0035\4\b\0005\5\a\0=\5\t\0045\5\n\0=\5\v\4=\4\f\3D\0\3\0\vschema\fnum_ctx\1\0\1\fdefault\3€€\1\nmodel\1\0\2\fnum_ctx\0\nmodel\0\1\0\1\fdefault\16modelo.gguf\benv\1\0\2\vschema\0\benv\0\1\0\2\burl\31http://100.108.246.43:8080\fapi_key\tnone\22openai_compatible\vextend\27codecompanion.adapters\frequire¬\4\1\0\6\0\29\0%6\0\0\0009\0\1\0009\0\2\0005\2\3\0'\3\4\0'\4\5\0005\5\6\0B\0\5\0016\0\0\0009\0\1\0009\0\2\0005\2\a\0'\3\b\0'\4\t\0005\5\n\0B\0\5\0016\0\v\0'\2\f\0B\0\2\0029\0\r\0005\2\21\0005\3\15\0005\4\14\0=\4\16\0035\4\17\0=\4\18\0035\4\19\0=\4\20\3=\3\22\0025\3\26\0005\4\24\0003\5\23\0=\5\25\4=\4\27\3=\3\28\2B\0\2\1K\0\1\0\radapters\thttp\1\0\1\thttp\0\22openai_compatible\1\0\1\22openai_compatible\0\0\17interactions\1\0\2\17interactions\0\radapters\0\bcmd\1\0\1\fadapter\22openai_compatible\vinline\1\0\1\fadapter\22openai_compatible\tchat\1\0\3\vinline\0\bcmd\0\tchat\0\1\0\1\fadapter\22openai_compatible\nsetup\18codecompanion\frequire\1\0\1\tdesc\14AI Inline\27<cmd>CodeCompanion<cr>\15<leader>ai\1\3\0\0\6n\6v\1\0\1\tdesc\fAI Chat&<cmd>CodeCompanionChat Toggle<cr>\15<leader>aa\1\3\0\0\6n\6v\bset\vkeymap\bvim\0" },
    loaded = false,
    needs_bufread = false,
    only_cond = false,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/opt/codecompanion.nvim",
    url = "https://github.com/olimorris/codecompanion.nvim"
  },
  ["friendly-snippets"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/friendly-snippets",
    url = "https://github.com/rafamadriz/friendly-snippets"
  },
  harpoon = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/harpoon",
    url = "https://github.com/theprimeagen/harpoon"
  },
  ["lsp-zero.nvim"] = {
    config = { "\27LJ\2\n°\3\0\0\f\0\24\0'6\0\0\0'\2\1\0B\0\2\0029\1\2\0B\1\1\0016\1\0\0'\3\3\0B\1\2\0029\2\4\0B\2\1\0029\3\5\0015\5\t\0005\6\a\0005\a\6\0=\a\b\6=\6\n\0059\6\v\0019\6\f\0069\6\r\0065\b\15\0009\t\v\0019\t\14\tB\t\1\2=\t\16\b9\t\v\0019\t\17\t5\v\18\0B\t\2\2=\t\19\b9\t\20\2B\t\1\2=\t\21\b9\t\22\2B\t\1\2=\t\23\bB\6\2\2=\6\v\5B\3\2\1K\0\1\0\f<S-Tab>\28select_prev_or_fallback\n<Tab>\17tab_complete\t<CR>\1\0\1\vselect\2\fconfirm\14<C-Space>\1\0\4\14<C-Space>\0\n<Tab>\0\f<S-Tab>\0\t<CR>\0\rcomplete\vinsert\vpreset\fmapping\vwindow\1\0\2\vwindow\0\fmapping\0\15completion\1\0\1\15completion\0\1\0\1\14scrolloff\3\0\nsetup\15cmp_action\bcmp\15extend_cmp\rlsp-zero\frequire\0" },
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/lsp-zero.nvim",
    url = "https://github.com/VonHeikemen/lsp-zero.nvim"
  },
  ["mason-lspconfig.nvim"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/mason-lspconfig.nvim",
    url = "https://github.com/williamboman/mason-lspconfig.nvim"
  },
  ["mason.nvim"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/mason.nvim",
    url = "https://github.com/williamboman/mason.nvim"
  },
  ["nvim-cmp"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/nvim-cmp",
    url = "https://github.com/hrsh7th/nvim-cmp"
  },
  ["nvim-highlight-colors"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/nvim-highlight-colors",
    url = "https://github.com/brenoprata10/nvim-highlight-colors"
  },
  ["nvim-lspconfig"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/nvim-lspconfig",
    url = "https://github.com/neovim/nvim-lspconfig"
  },
  ["nvim-treesitter"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/nvim-treesitter",
    url = "https://github.com/nvim-treesitter/nvim-treesitter"
  },
  ofirkai = {
    config = { "\27LJ\2\n7\0\0\3\0\3\0\0056\0\0\0009\0\1\0'\2\2\0B\0\2\1K\0\1\0\24colorscheme ofirkai\bcmd\bvim\0" },
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/ofirkai",
    url = "https://github.com/ofirgall/ofirkai.nvim"
  },
  ["packer.nvim"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/packer.nvim",
    url = "https://github.com/wbthomason/packer.nvim"
  },
  playground = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/playground",
    url = "https://github.com/nvim-treesitter/playground"
  },
  ["plenary.nvim"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/plenary.nvim",
    url = "https://github.com/nvim-lua/plenary.nvim"
  },
  ["telescope.nvim"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/telescope.nvim",
    url = "https://github.com/nvim-telescope/telescope.nvim"
  },
  undotree = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/undotree",
    url = "https://github.com/mbbill/undotree"
  },
  ["vim-fugitive"] = {
    loaded = true,
    path = "/home/kr8zy/.local/share/nvim/site/pack/packer/start/vim-fugitive",
    url = "https://github.com/tpope/vim-fugitive"
  }
}

time([[Defining packer_plugins]], false)
-- Config for: lsp-zero.nvim
time([[Config for lsp-zero.nvim]], true)
try_loadstring("\27LJ\2\n°\3\0\0\f\0\24\0'6\0\0\0'\2\1\0B\0\2\0029\1\2\0B\1\1\0016\1\0\0'\3\3\0B\1\2\0029\2\4\0B\2\1\0029\3\5\0015\5\t\0005\6\a\0005\a\6\0=\a\b\6=\6\n\0059\6\v\0019\6\f\0069\6\r\0065\b\15\0009\t\v\0019\t\14\tB\t\1\2=\t\16\b9\t\v\0019\t\17\t5\v\18\0B\t\2\2=\t\19\b9\t\20\2B\t\1\2=\t\21\b9\t\22\2B\t\1\2=\t\23\bB\6\2\2=\6\v\5B\3\2\1K\0\1\0\f<S-Tab>\28select_prev_or_fallback\n<Tab>\17tab_complete\t<CR>\1\0\1\vselect\2\fconfirm\14<C-Space>\1\0\4\14<C-Space>\0\n<Tab>\0\f<S-Tab>\0\t<CR>\0\rcomplete\vinsert\vpreset\fmapping\vwindow\1\0\2\vwindow\0\fmapping\0\15completion\1\0\1\15completion\0\1\0\1\14scrolloff\3\0\nsetup\15cmp_action\bcmp\15extend_cmp\rlsp-zero\frequire\0", "config", "lsp-zero.nvim")
time([[Config for lsp-zero.nvim]], false)
-- Config for: ofirkai
time([[Config for ofirkai]], true)
try_loadstring("\27LJ\2\n7\0\0\3\0\3\0\0056\0\0\0009\0\1\0'\2\2\0B\0\2\1K\0\1\0\24colorscheme ofirkai\bcmd\bvim\0", "config", "ofirkai")
time([[Config for ofirkai]], false)

-- Command lazy-loads
time([[Defining lazy-load commands]], true)
pcall(vim.api.nvim_create_user_command, 'CodeCompanion', function(cmdargs)
          require('packer.load')({'codecompanion.nvim'}, { cmd = 'CodeCompanion', l1 = cmdargs.line1, l2 = cmdargs.line2, bang = cmdargs.bang, args = cmdargs.args, mods = cmdargs.mods }, _G.packer_plugins)
        end,
        {nargs = '*', range = true, bang = true, complete = function()
          require('packer.load')({'codecompanion.nvim'}, {}, _G.packer_plugins)
          return vim.fn.getcompletion('CodeCompanion ', 'cmdline')
      end})
pcall(vim.api.nvim_create_user_command, 'CodeCompanionChat', function(cmdargs)
          require('packer.load')({'codecompanion.nvim'}, { cmd = 'CodeCompanionChat', l1 = cmdargs.line1, l2 = cmdargs.line2, bang = cmdargs.bang, args = cmdargs.args, mods = cmdargs.mods }, _G.packer_plugins)
        end,
        {nargs = '*', range = true, bang = true, complete = function()
          require('packer.load')({'codecompanion.nvim'}, {}, _G.packer_plugins)
          return vim.fn.getcompletion('CodeCompanionChat ', 'cmdline')
      end})
pcall(vim.api.nvim_create_user_command, 'CodeCompanionActions', function(cmdargs)
          require('packer.load')({'codecompanion.nvim'}, { cmd = 'CodeCompanionActions', l1 = cmdargs.line1, l2 = cmdargs.line2, bang = cmdargs.bang, args = cmdargs.args, mods = cmdargs.mods }, _G.packer_plugins)
        end,
        {nargs = '*', range = true, bang = true, complete = function()
          require('packer.load')({'codecompanion.nvim'}, {}, _G.packer_plugins)
          return vim.fn.getcompletion('CodeCompanionActions ', 'cmdline')
      end})
time([[Defining lazy-load commands]], false)


_G._packer.inside_compile = false
if _G._packer.needs_bufread == true then
  vim.cmd("doautocmd BufRead")
end
_G._packer.needs_bufread = false

if should_profile then save_profiles() end

end)

if not no_errors then
  error_msg = error_msg:gsub('"', '\\"')
  vim.api.nvim_command('echohl ErrorMsg | echom "Error in packer_compiled: '..error_msg..'" | echom "Please check your config for correctness" | echohl None')
end
