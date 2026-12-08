local M = {}

M.type = "dark"

-- Base46 palette structure
M.base_30 = {
  white = "#b8b8b8",
  darker_black = "#141414",
  black = "#191919", -- main background
  black2 = "#212121",
  one_bg = "#262626",
  one_bg2 = "#303030",
  one_bg3 = "#3d3d3d",
  grey = "#4a4a4a",
  grey_fg = "#5e5e5e",
  grey_fg2 = "#717171",
  light_grey = "#858585",
  line = "#262626",
  pmenu_bg = "#b8b8b8",
  folder_bg = "#858585",

  -- Monochrome mapping for status accents
  red = "#717171",
  baby_pink = "#858585",
  pink = "#999999",
  error_red = "#e8e8e8",
  orange = "#858585",
  yellow = "#999999",
  green = "#b8b8b8",
  citron = "#b8b8b8",
  teal = "#717171",
  nord_blue = "#858585",
  blue = "#b8b8b8",
  vibrant_green = "#e8e8e8",
  purple = "#999999",
}

M.base_16 = {
  base00 = "#191919",
  base01 = "#212121",
  base02 = "#262626",
  base03 = "#5e5e5e",
  base04 = "#717171",
  base05 = "#b8b8b8",
  base06 = "#e8e8e8",
  base07 = "#e8e8e8",
  base08 = "#717171",
  base09 = "#858585",
  base0A = "#999999",
  base0B = "#b8b8b8",
  base0C = "#858585",
  base0D = "#b8b8b8",
  base0E = "#999999",
  base0F = "#858585",
}

return M
