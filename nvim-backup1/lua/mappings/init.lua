require("mappings.rust")
require("mappings.sql")
require("mappings.templ")
require("mappings.markdown")

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
