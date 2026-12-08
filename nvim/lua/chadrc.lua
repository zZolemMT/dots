-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "catppuccin",
  theme = "wallsync",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.nvdash = {
  load_on_startup = true,
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
--}
}

M.ui = {
   theme = "catppuccin",
   statusline = {
     theme = "default",
     separator_style = "default",
     order = { "mode", "f", "git", "%=", "lsp_msg", "%=", "lsp", "cwd", "xyz", "abc" },
     modules = {
       abc = function()
         return ""
       end,

       xyz =  " ",
       cat_abc = "ฅ^>⩊<^ฅ",
       f = "%F"
     }
   },
 }

M.base46 = {
  theme = "catppuccin", -- Set as default
  -- Add your custom folder so the theme switcher picks it up!
  extended_integrations = {},
  theme_toggle = { "catppuccin", "one_light" },
}

-- Point NvChad to scan your custom themes folder
vim.opt.rtp:append("~/.config/nvim/lua/themes")

-- return M

return M
