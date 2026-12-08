c.url.searchengines = {
# note - if you use duckduckgo, you can make use of its built in bangs, of which there are many! https://duckduckgo.com/bangs
        'DEFAULT': 'https://duckduckgo.com/?q={}',
        '!ddg': 'https://noai.duckduckgo.com/?q={}',
        '!gh': 'https://github.com/search?o=desc&q={}&s=stars',
        '!yt': 'https://www.youtube.com/results?search_query={}',
}

# Keybindings
config.bind(';', 'cmd-set-text :')
c.window.hide_decoration = True
config.bind('xt', 'config-cycle window.hide_decoration true false')

c.tabs.show = "always"
config.bind('tt', 'config-cycle tabs.show always switching')

config.bind(',m', 'spawn open -a IINA {url}')
config.bind(',M', 'hint links spawn open -a IINA {hint-url}')

# Dark Mode
c.colors.webpage.preferred_color_scheme = "dark"
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.algorithm = "lightness-cielab"
# Prevent dark mode from messing up images
c.colors.webpage.darkmode.policy.images = "never"

# Toggle dark mode with 'td'
config.bind('td', 'config-cycle colors.webpage.darkmode.enabled true false')

# Startpage
c.url.start_pages = '~/.config/qutebrowser/startpage/index.html'
c.url.default_page = '~/.config/qutebrowser/startpage/index.html'

# Visual Configs
c.scrolling.smooth = True
c.fonts.web.family.standard = "Iosevka Term"
c.fonts.web.family.fixed = "Iosevka Term"
c.fonts.web.family.sans_serif = "Iosevka Term"
c.fonts.default_size = "15pt"

c.statusbar.position = "bottom"
c.statusbar.show = "in-mode"
c.tabs.position = "top"

c.content.user_stylesheets = ["~/.config/qutebrowser/stylesheets/monochrome.css"]

# c.window.transparent = True 
# c.colors.webpage.bg = '#00000000'
c.tabs.indicator.width = 0
c.tabs.tabs_are_windows = False
config.bind('tw', 'config-cycle tabs.tabs_are_windows true false')
config.bind('<p><a><s><s>', 'mode-enter passthrough')

# Colour Scheme
# Load autoconfig.yml settings if any exist
config.load_autoconfig()

# --- Palette Definitions ---
bg_dark      = "#191919"  # Main background
bg_alt       = "#262626"  # Lighter dark / highlights
bg_selected  = "#3d3d3d"  # Active selection
fg_muted     = "#717171"  # Subdued text
fg_main      = "#b8b8b8"  # Main text
fg_bright    = "#e8e8e8"  # Active / focused text

# --- Completion Menu ---
c.colors.completion.category.bg = bg_dark
c.colors.completion.category.fg = fg_bright
c.colors.completion.category.border.top = bg_dark
c.colors.completion.category.border.bottom = bg_dark
c.colors.completion.even.bg = bg_dark
c.colors.completion.odd.bg = bg_alt
c.colors.completion.fg = fg_main
c.colors.completion.item.selected.bg = bg_selected
c.colors.completion.item.selected.fg = fg_bright
c.colors.completion.item.selected.border.top = bg_selected
c.colors.completion.item.selected.border.bottom = bg_selected
c.colors.completion.match.fg = fg_bright

# --- Statusbar ---
c.colors.statusbar.normal.bg = bg_dark
c.colors.statusbar.normal.fg = fg_main
c.colors.statusbar.insert.bg = bg_selected
c.colors.statusbar.insert.fg = fg_bright
c.colors.statusbar.command.bg = bg_alt
c.colors.statusbar.command.fg = fg_main
c.colors.statusbar.caret.bg = bg_selected
c.colors.statusbar.caret.fg = fg_bright
c.colors.statusbar.progress.bg = fg_muted
c.colors.statusbar.url.fg = fg_main
c.colors.statusbar.url.success.http.fg = fg_main
c.colors.statusbar.url.success.https.fg = fg_main

# --- Tabs ---
c.colors.tabs.bar.bg = bg_dark
c.colors.tabs.even.bg = bg_dark
c.colors.tabs.even.fg = fg_muted
c.colors.tabs.odd.bg = bg_dark
c.colors.tabs.odd.fg = fg_muted
c.colors.tabs.selected.even.bg = bg_alt
c.colors.tabs.selected.even.fg = fg_bright
c.colors.tabs.selected.odd.bg = bg_alt
c.colors.tabs.selected.odd.fg = fg_bright

# --- Webpage Dark Mode ---
# Forces web pages to render in dark mode matching your aesthetic
c.colors.webpage.preferred_color_scheme = "dark"
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.algorithm = "lightness-cielab"
