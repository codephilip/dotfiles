-- =========================================================
-- Theme resolution
--
-- Reads ~/.config/theme/current -- the same file zsh, ghostty and
-- delta read -- and maps the name to the plugin, colorscheme and
-- lualine theme that implement it.
--
-- Unlike the other tools, nvim does not consume the THEME_* hex
-- values. Each colorscheme plugin ships its own, far more detailed,
-- highlight definitions (treesitter captures, LSP semantic tokens,
-- diagnostics). Re-deriving those from sixteen ANSI slots would be
-- strictly worse, so here the shared file only decides *which*
-- plugin is in charge.
--
-- Every plugin is installed; only the active one is loaded
-- eagerly. Switching themes therefore needs a restart, not a
-- :Lazy sync.
-- =========================================================

local M = {}

local FALLBACK = "tokyonight"

-- `plugin` names the spec in plugins/ui.lua that implements a theme,
-- for the themes that share one (cyberdream, fluoromachine, base16);
-- the original four are matched by theme name instead. `variant` is
-- passed to plugins that take one. colorscheme = nil means the plugin
-- applies highlights itself (mini.base16) rather than via :colorscheme.
---@type table<string, { colorscheme: string?, lualine: string, plugin: string?, variant: string? }>
M.themes = {
  ["tokyonight"] = {
    colorscheme = "tokyonight-night",
    lualine = "tokyonight",
  },
  ["solarized-osaka"] = {
    -- The -vivid variant, as in craftzdog's own config: the same palette
    -- with text brightened for contrast. Everything outside nvim uses
    -- the plain palette, which vivid only lightens. For the unsuffixed
    -- dark default, set this to "solarized-osaka".
    colorscheme = "solarized-osaka-vivid",
    -- The plugin ships a lightline theme but no lualine one, so let
    -- lualine derive its colours from the loaded highlight groups.
    lualine = "auto",
  },
  ["catppuccin-mocha"] = {
    colorscheme = "catppuccin-mocha",
    lualine = "catppuccin",
  },
  ["gruvbox"] = {
    -- Hard contrast is set in the plugin's opts (plugins/ui.lua), not by
    -- a colorscheme name: gruvbox.nvim ships just the one.
    colorscheme = "gruvbox",
    lualine = "gruvbox",
  },

  -- Neon / hacker set ----------------------------------------------------
  -- cyberdream is the neon-on-black scheme; one plugin covers the three
  -- terminal themes in that family.
  ["cyberpunk-icy"] = { plugin = "cyberdream", colorscheme = "cyberdream", lualine = "auto" },
  ["cyberdyne"] = { plugin = "cyberdream", colorscheme = "cyberdream", lualine = "auto" },
  ["blue-matrix"] = { plugin = "cyberdream", colorscheme = "cyberdream", lualine = "auto" },
  -- fluoromachine ships the synthwave and outrun palettes as variants.
  ["synthwave"] = { plugin = "fluoromachine", variant = "fluoromachine", colorscheme = "fluoromachine", lualine = "auto" },
  ["outrun-electric"] = { plugin = "fluoromachine", variant = "retrowave", colorscheme = "fluoromachine", lualine = "auto" },
  ["oxocarbon"] = { plugin = "oxocarbon", colorscheme = "oxocarbon", lualine = "auto" },
  ["poimandres"] = { plugin = "poimandres", colorscheme = "poimandres", lualine = "auto" },
  -- No colorscheme plugin matches these, so mini.base16 builds one from
  -- the same palettes/<name>.sh Ghostty uses: an exact match by design.
  ["matrix"] = { plugin = "base16", lualine = "auto" },
  ["amber-crt"] = { plugin = "base16", lualine = "auto" },
}

local function read_current()
  -- current.nvim is set by `theme <name> nvim`, to give the editor a
  -- different theme from everything else; current is the shared one.
  local path = vim.fn.expand("~/.config/theme/current.nvim")
  if vim.fn.filereadable(path) == 0 then
    path = vim.fn.expand("~/.config/theme/current")
  end
  local fd = io.open(path, "r")
  if not fd then
    return FALLBACK
  end

  local line = fd:read("l")
  fd:close()

  if not line then
    return FALLBACK
  end

  local name = line:gsub("%s", "")
  -- An unknown name means the file and this table have drifted. Fall
  -- back rather than letting vim.cmd.colorscheme throw at startup,
  -- which would leave the editor unusably unstyled.
  if name == "" then
    return FALLBACK
  end
  -- A theme made by `theme add` has a palette file but no entry above:
  -- build it with mini.base16 from that file, so it matches Ghostty.
  if not M.themes[name] then
    local palette = vim.fn.expand("~/.config/theme/palettes/" .. name .. ".sh")
    if vim.fn.filereadable(palette) == 0 then
      return FALLBACK
    end
    M.themes[name] = { plugin = "base16", lualine = "auto" }
  end

  return name
end

M.name = read_current()
M.current = M.themes[M.name]

---@param name string
---@return boolean
function M.is_active(name)
  return name == M.name
end

---@param plugin string
---@return boolean
function M.uses(plugin)
  return M.current.plugin == plugin
end

-- THEME_* hex values from the active palettes/<name>.sh, keyed without
-- the prefix ("BG", "BR_RED", ...). Only mini.base16 needs these.
---@return table<string, string>
function M.palette()
  local vals = {}
  local path = vim.fn.expand("~/.config/theme/palettes/" .. M.name .. ".sh")
  local fd = io.open(path, "r")
  if not fd then
    return vals
  end
  for line in fd:lines() do
    local key, hex = line:match('^%s*THEME_([%w_]+)="(#%x%x%x%x%x%x)"')
    if key then
      vals[key] = hex
    end
  end
  fd:close()
  return vals
end

-- Clear the background of the editor's base groups so Ghostty's blur
-- shows through, for schemes with no transparency option of their own.
function M.clear_background()
  for _, group in ipairs({
    "Normal", "NormalNC", "NormalFloat", "FloatBorder", "SignColumn",
    "LineNr", "FoldColumn", "EndOfBuffer", "StatusLine", "StatusLineNC",
  }) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, group, hl)
  end
end

return M
