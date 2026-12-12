# =========================================================
# Outrun Electric
#
# 80s outrun: hot pink and electric blue on midnight indigo. ANSI
# values are verbatim from Ghostty's bundled "Outrun Electric". Its
# selection (#ba45a3) is a bright magenta bar; darkened here so fzf
# and k9s row highlights stay readable.
#
# Neovim: fluoromachine (retrowave). bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="outrun-electric"
THEME_LABEL="Outrun Electric"
THEME_BLURB="hot pink and electric blue on midnight indigo"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="outrun-electric"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#0c0a20"
THEME_FG="#f2f3f7"
THEME_BG_HL="#1d1840"
THEME_SELECTION="#4a1f5e"
THEME_CURSOR="#ff2afc"
THEME_CURSOR_TEXT="#0c0a20"

# --- Semantic --------------------------------------------
THEME_GREY="#546a90"        # comments, autosuggestions, dim UI
THEME_ORANGE="#ff8c42"      # prompt command timer
THEME_ACCENT="#ff2afc"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#1d1840"
THEME_SURFACE_ALT="#2c2560"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#131033"
THEME_RED="#e61f44"
THEME_GREEN="#a7da1e"
THEME_YELLOW="#ffd400"
THEME_BLUE="#1ea8fc"
THEME_MAGENTA="#ff2afc"
THEME_CYAN="#42c6ff"
THEME_WHITE="#f2f3f7"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#546a90"
THEME_BR_RED="#ef6d85"
THEME_BR_GREEN="#c6e76d"
THEME_BR_YELLOW="#ffe359"
THEME_BR_BLUE="#6dc6fd"
THEME_BR_MAGENTA="#df85ff"
THEME_BR_CYAN="#84daff"
THEME_BR_WHITE="#ffffff"
