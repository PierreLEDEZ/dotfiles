-- -- Pull in the wezterm API
-- local wezterm = require 'wezterm'

-- -- This will hold the configuration.
-- local config = wezterm.config_builder()

-- -- This is where you actually apply your config choices.

-- -- For example, changing the initial geometry for new windows:
-- config.initial_cols = 120
-- config.initial_rows = 28

-- -- or, changing the font size and color scheme.
-- config.font_size = 10
-- -- config.color_scheme = 'Brogrammer (Gogh)'
-- config.color_scheme = 'Gruvbox dark, pale (base16)'
-- -- config.color_scheme = 'Firewatch'

-- -- Load the theme rotator plugin
-- -- local theme_rotator = wezterm.plugin.require 'https://github.com/koh-sh/wezterm-theme-rotator'

-- -- Apply the plugin
-- -- theme_rotator.apply_to_config(config)


-- local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")
-- tabline.setup({
--   options = {
--     icons_enabled = true,
--     theme = 'Catppuccin Mocha',
--     tabs_enabled = true,
--     theme_overrides = {},
--     section_separators = {
--       left = wezterm.nerdfonts.pl_left_hard_divider,
--       right = wezterm.nerdfonts.pl_right_hard_divider,
--     },
--     component_separators = {
--       left = wezterm.nerdfonts.pl_left_soft_divider,
--       right = wezterm.nerdfonts.pl_right_soft_divider,
--     },
--     tab_separators = {
--       left = wezterm.nerdfonts.pl_left_hard_divider,
--       right = wezterm.nerdfonts.pl_right_hard_divider,
--     },
--   },
--   sections = {
--     tabline_a = { 'mode' },
--     tabline_b = { 'workspace' },
--     tabline_c = { ' ' },
--     tab_active = {
--       'index',
--       { 'parent', padding = 0 },
--       '/',
--       { 'cwd', padding = { left = 0, right = 1 } },
--       { 'zoomed', padding = 0 },
--     },
--     tab_inactive = { 'index', { 'process', padding = { left = 0, right = 1 } } },
--     tabline_x = { 'ram', 'cpu' },
--     tabline_y = { 'datetime', 'battery' },
--     tabline_z = { 'domain' },
--   },
--   extensions = {},
-- })
-- tabline.apply_to_config(config)

-- -- Finally, return the configuration to wezterm:
-- return config
-- ~/.wezterm.lua  (sur Windows : C:\Users\<toi>\.wezterm.lua)
-- Config pour un hôte Windows utilisé principalement dans WSL,
-- avec une status bar powerline maison (Gruvbox dark, hard).

local wezterm = require 'wezterm'
local act = wezterm.action

local config = wezterm.config_builder()

--------------------------------------------------------------------------------
-- Palette Gruvbox dark, hard (utilisée par la status bar ci-dessous)
--------------------------------------------------------------------------------
local C = {
  crust    = '#1d2021', -- bg0_hard (fond de la barre)
  base     = '#282828', -- bg0
  surface0 = '#3c3836', -- bg1
  surface1 = '#504945', -- bg2
  text     = '#ebdbb2', -- fg
  blue     = '#83a598', -- bleu vif  (segment workspace)
  green    = '#b8bb26', -- vert vif  (batterie)
  peach    = '#fe8019', -- orange    (indicateur leader)
  mauve    = '#fabd2f', -- jaune     (onglet actif)
  red      = '#fb4934', -- rouge vif
}

-- Glyphes powerline (nécessitent une Nerd Font)
local SOLID_LEFT   = utf8.char(0xe0b2) -- 
local ROUND_LEFT   = utf8.char(0xe0b6) -- 
local ROUND_RIGHT  = utf8.char(0xe0b4) -- 
local ARROW_RIGHT  = utf8.char(0xe0b0) -- 

--------------------------------------------------------------------------------
-- WSL : démarrer directement dans ta distro Linux
--------------------------------------------------------------------------------
-- Vérifie le nom exact avec `wsl -l -v` puis adapte "WSL:Ubuntu" ci-dessous.
config.default_domain = 'WSL:Ubuntu'

config.launch_menu = {
  { label = 'WSL — Ubuntu', domain = { DomainName = 'WSL:Ubuntu' } },
  { label = 'PowerShell', args = { 'powershell.exe', '-NoLogo' } },
  { label = 'CMD', args = { 'cmd.exe' } },
}

--------------------------------------------------------------------------------
-- Police et rendu
--------------------------------------------------------------------------------
-- Installe une Nerd Font côté Windows, sinon icônes = carrés :
--   winget install --id=DEVCOM.FiraCodeNerdFont
config.font = wezterm.font_with_fallback {
  'FiraCode Nerd Font',
  'Symbols Nerd Font Mono',
}
config.font_size = 11
-- config.line_height = 1.1
config.freetype_load_target = 'Light'

--------------------------------------------------------------------------------
-- Apparence
--------------------------------------------------------------------------------
config.color_scheme = 'Gruvbox dark, hard (base16)'
config.colors = { tab_bar = { background = C.crust } }

config.window_background_opacity = 0.92
config.win32_system_backdrop = 'Acrylic' -- Windows 11 ; retire cette ligne + celle du dessus si Win10
config.window_padding = { left = 8, right = 8, top = 6, bottom = 2 }
config.window_decorations = 'RESIZE'
config.adjust_window_size_when_changing_font_size = false

config.default_cursor_style = 'BlinkingBar'
config.cursor_blink_rate = 500
config.scrollback_lines = 10000
config.audible_bell = 'Disabled'

--------------------------------------------------------------------------------
-- Barre d'onglets (mode "retro" = contrôle total pour la status bar)
--------------------------------------------------------------------------------
config.enable_tab_bar = true             -- visible en solo ; masquée auto sous Zellij (cf. update-status)
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true          -- la barre en bas, façon status bar
config.hide_tab_bar_if_only_one_tab = false -- toujours visible (sinon pas de statut)
config.tab_max_width = 32
config.show_new_tab_button_in_tab_bar = false

--------------------------------------------------------------------------------
-- Onglets stylés (pilules powerline)
--------------------------------------------------------------------------------
local function basename(s)
  if not s then return '' end
  return (s:gsub('[/\\]$', ''):match('([^/\\]+)$')) or s
end

-- Extrait le chemin d'un cwd WezTerm (objet Url récent ou ancienne string file://)
local function url_to_path(cwd)
  if not cwd then return nil end
  if type(cwd) == 'userdata' then return cwd.file_path end
  return (tostring(cwd):gsub('^file://[^/]*', ''))
end

wezterm.on('format-tab-title', function(tab, _, _, _, _, max_width)
  local bg = tab.is_active and C.mauve or C.surface0
  local fg = tab.is_active and C.crust or C.text
  -- Sur WSL, foreground_process_name vaut "wslhost.exe" (inutile) : on affiche
  -- plutôt le dossier courant (via OSC 7), sinon le titre du shell.
  local title = tab.tab_title
  if not title or #title == 0 then
    local dir = basename(url_to_path(tab.active_pane.current_working_dir) or '')
    if dir ~= '' then
      title = dir
    elseif tab.active_pane.title and #tab.active_pane.title > 0 then
      title = tab.active_pane.title
    else
      title = 'shell'
    end
  end
  title = wezterm.truncate_right(title, max_width - 6)
  local idx = tostring(tab.tab_index + 1)
  return {
    { Background = { Color = C.crust } }, { Foreground = { Color = bg } }, { Text = ROUND_LEFT },
    { Background = { Color = bg } },       { Foreground = { Color = fg } },
    { Text = ' ' .. idx .. '  ' .. title .. ' ' },
    { Background = { Color = C.crust } }, { Foreground = { Color = bg } }, { Text = ROUND_RIGHT },
    { Text = ' ' },
  }
end)

--------------------------------------------------------------------------------
-- Status bar maison : gauche = indicateur "leader", droite = infos powerline
--------------------------------------------------------------------------------
local function pane_cwd(pane)
  local ok, cwd = pcall(function() return pane:get_current_working_dir() end)
  if not ok then return nil end
  return url_to_path(cwd)
end

-- Assemble une suite de segments {text, fg, bg} en chevrons powerline (côté droit)
local function powerline_right(segments)
  local out = {}
  local prev_bg = C.crust
  for _, s in ipairs(segments) do
    out[#out + 1] = { Foreground = { Color = s.bg } }
    out[#out + 1] = { Background = { Color = prev_bg } }
    out[#out + 1] = { Text = SOLID_LEFT }
    out[#out + 1] = { Foreground = { Color = s.fg } }
    out[#out + 1] = { Background = { Color = s.bg } }
    out[#out + 1] = { Text = ' ' .. s.text .. ' ' }
    prev_bg = s.bg
  end
  return wezterm.format(out)
end

wezterm.on('update-status', function(window, pane)
  -- Gauche : indicateur quand la touche leader (Ctrl+a) est armée
  if window:leader_is_active() then
    window:set_left_status(wezterm.format {
      { Background = { Color = C.peach } }, { Foreground = { Color = C.crust } },
      { Text = ' ' .. wezterm.nerdfonts.md_keyboard_outline .. ' LEADER ' },
      { Background = { Color = C.crust } }, { Foreground = { Color = C.peach } },
      { Text = ARROW_RIGHT .. ' ' },
    })
  else
    window:set_left_status ''
  end

  -- Droite : workspace  |  dossier courant  |  (batterie)  |  heure
  local segments = {}
  segments[#segments + 1] = {
    text = wezterm.nerdfonts.cod_terminal .. ' ' .. window:active_workspace(),
    fg = C.crust, bg = C.blue,
  }

  local cwd = pane_cwd(pane)
  if cwd then
    segments[#segments + 1] = {
      text = wezterm.nerdfonts.md_folder .. ' ' .. basename(cwd),
      fg = C.text, bg = C.surface1,
    }
  end

  local bat = wezterm.battery_info()
  if bat and #bat > 0 then
    local pct = math.floor(bat[1].state_of_charge * 100)
    segments[#segments + 1] = {
      text = wezterm.nerdfonts.md_battery .. ' ' .. pct .. '%',
      fg = C.crust, bg = C.green,
    }
  end

  segments[#segments + 1] = {
    text = wezterm.nerdfonts.md_clock_outline .. ' ' .. wezterm.strftime '%H:%M',
    fg = C.text, bg = C.surface0,
  }

  window:set_right_status(powerline_right(segments))
end)

--------------------------------------------------------------------------------
-- Plein écran
--------------------------------------------------------------------------------
-- Démarre directement en plein écran (recouvre la barre des tâches Windows).
-- Commente ce bloc si tu préfères une fenêtre normale au lancement.
wezterm.on('gui-startup', function(cmd)
  local _, _, window = wezterm.mux.spawn_window(cmd or {})
  window:gui_window():toggle_fullscreen()
end)

--------------------------------------------------------------------------------
-- Raccourcis clavier — style tmux avec touche leader (Ctrl+a)
--------------------------------------------------------------------------------
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }
 
config.keys = {
  -- Diviser le pane : v = côte à côte (division verticale), - = l'un sous l'autre
  { key = 'v', mods = 'LEADER', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = '-', mods = 'LEADER', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
 
  { key = 'h', mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },
 
  { key = 'LeftArrow',  mods = 'LEADER|SHIFT', action = act.AdjustPaneSize { 'Left', 5 } },
  { key = 'RightArrow', mods = 'LEADER|SHIFT', action = act.AdjustPaneSize { 'Right', 5 } },
  { key = 'UpArrow',    mods = 'LEADER|SHIFT', action = act.AdjustPaneSize { 'Up', 3 } },
  { key = 'DownArrow',  mods = 'LEADER|SHIFT', action = act.AdjustPaneSize { 'Down', 3 } },
 
  { key = 'z', mods = 'LEADER', action = act.TogglePaneZoomState },
  { key = 'x', mods = 'LEADER', action = act.CloseCurrentPane { confirm = true } },
 
  { key = 't', mods = 'LEADER', action = act.SpawnTab 'CurrentPaneDomain' },
  { key = 'n', mods = 'LEADER', action = act.ActivateTabRelative(1) },
  { key = 'p', mods = 'LEADER', action = act.ActivateTabRelative(-1) },
  -- Onglets 1 à 5 : touches de la rangée des chiffres SANS Maj (AZERTY)
  { key = '&',  mods = 'LEADER', action = act.ActivateTab(0) }, -- touche 1
  { key = 'é',  mods = 'LEADER', action = act.ActivateTab(1) }, -- touche 2
  { key = '"',  mods = 'LEADER', action = act.ActivateTab(2) }, -- touche 3
  { key = "'",  mods = 'LEADER', action = act.ActivateTab(3) }, -- touche 4
  { key = '(',  mods = 'LEADER', action = act.ActivateTab(4) }, -- touche 5
 
  { key = 'f', mods = 'LEADER', action = act.Search { CaseInSensitiveString = '' } },
  { key = 'c', mods = 'LEADER', action = act.ActivateCopyMode },
  { key = 'r', mods = 'LEADER', action = act.ReloadConfiguration },
 
  -- Masquer / afficher la barre WezTerm : Leader + b
  -- (sous Zellij, on la masque pour ne pas avoir deux barres empilées)
  { key = 'b', mods = 'LEADER', action = wezterm.action_callback(function(window, _)
      local o = window:get_config_overrides() or {}
      o.enable_tab_bar = not (o.enable_tab_bar ~= false)
      window:set_config_overrides(o)
  end) },
 
  -- Double Ctrl+a : envoie un vrai Ctrl+a au shell/Zellij (début de ligne),
  -- puisque Ctrl+a seul est "capté" par le leader WezTerm.
  { key = 'a', mods = 'LEADER|CTRL', action = act.SendKey { key = 'a', mods = 'CTRL' } },
 
  -- Sélecteur de workspaces (Leader + w) — pratique avec le switcher plus bas
  { key = 'w', mods = 'LEADER', action = act.ShowLauncherArgs { flags = 'WORKSPACES' } },
}

--------------------------------------------------------------------------------
-- PLUGINS OPTIONNELS (décommente pour activer ; téléchargés depuis GitHub au 1er lancement)
--------------------------------------------------------------------------------
-- 1) Switcher de workspaces facile (façon tmux-sessionizer, intègre zoxide) :
-- local switcher = wezterm.plugin.require 'https://github.com/MLFlexer/smart_workspace_switcher.wezterm'
-- switcher.apply_to_config(config)

-- 2) Sauvegarde/restauration de sessions (fenêtres, onglets, panes) :
-- local resurrect = wezterm.plugin.require 'https://github.com/MLFlexer/resurrect.wezterm'
-- resurrect.state_manager.periodic_save()

-- 3) Si tu préfères une barre "toute faite" plutôt que la mienne, remplace tout
--    le bloc status bar ci-dessus par ce plugin (thème Catppuccin) :
-- wezterm.plugin.require('https://github.com/nekowinston/wezterm-bar').apply_to_config(config, {
--   position = 'bottom',
--   dividers = 'slant_right',
-- })
--
-- Liste complète des plugins : https://github.com/michaelbrusegard/awesome-wezterm

return config