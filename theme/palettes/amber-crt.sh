# =========================================================
# Amber CRT
#
# Monochrome amber phosphor. ANSI values are from Ghostty's bundled
# "Amber CRT Retro", bright black lifted from #6a4e00 so dim text is
# legible. Being monochrome, red and green are both amber: diffs and
# git status lose their colour signal. A mood theme, not a daily one.
#
# Neovim: mini.base16, built from this file. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="amber-crt"
THEME_LABEL="Amber CRT"
THEME_BLURB="monochrome amber phosphor, retro terminal"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="amber-crt"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#1a1200"
THEME_FG="#ffb000"
THEME_BG_HL="#2a1e00"
THEME_SELECTION="#3a2a00"
THEME_CURSOR="#ffb000"
THEME_CURSOR_TEXT="#1a1200"

# --- Semantic --------------------------------------------
THEME_GREY="#8a6a20"        # comments, autosuggestions, dim UI
THEME_ORANGE="#ff8c00"      # prompt command timer
THEME_ACCENT="#ffd27f"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#2a1e00"
THEME_SURFACE_ALT="#3a2a00"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#2a1e00"
THEME_RED="#ff6a00"
THEME_GREEN="#ffb000"
THEME_YELLOW="#ffc742"
THEME_BLUE="#ff8c00"
THEME_MAGENTA="#ffa033"
THEME_CYAN="#ffd27f"
THEME_WHITE="#ffd9a0"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#7a5c10"
THEME_BR_RED="#ff8a1e"
THEME_BR_GREEN="#ffc742"
THEME_BR_YELLOW="#ffe08a"
THEME_BR_BLUE="#ffab3d"
THEME_BR_MAGENTA="#ffc266"
THEME_BR_CYAN="#ffe3b0"
THEME_BR_WHITE="#fff0d6"
