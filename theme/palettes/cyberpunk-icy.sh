# =========================================================
# Cyberpunk Icy
#
# Neon on near-void black. ANSI values are verbatim from Ghostty's
# bundled "cyberpunk-icy". The theme has no orange, so the prompt
# timer gets a neon amber; grey is lifted above ANSI 8 (#444468),
# which is too dark to read as an autosuggestion over the blur.
#
# Neovim: cyberdream. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="cyberpunk-icy"
THEME_LABEL="Cyberpunk Icy"
THEME_BLURB="neon magenta, cyan and mint on void black"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="cyberpunk-icy"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#0a0a0f"
THEME_FG="#d4b3f7"
THEME_BG_HL="#1a1a2e"
THEME_SELECTION="#004d4d"
THEME_CURSOR="#00ffff"
THEME_CURSOR_TEXT="#0a0a0f"

# --- Semantic --------------------------------------------
THEME_GREY="#6a6a9a"        # comments, autosuggestions, dim UI
THEME_ORANGE="#ff9f1c"      # prompt command timer
THEME_ACCENT="#ff00ff"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#1a1a2e"
THEME_SURFACE_ALT="#2a2a48"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#1a1a2e"
THEME_RED="#ff0055"
THEME_GREEN="#00ff9f"
THEME_YELLOW="#fffc00"
THEME_BLUE="#7b2fff"
THEME_MAGENTA="#ff00ff"
THEME_CYAN="#00ffff"
THEME_WHITE="#d4b3f7"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#444468"
THEME_BR_RED="#ff3377"
THEME_BR_GREEN="#33ffb2"
THEME_BR_YELLOW="#fffe33"
THEME_BR_BLUE="#9955ff"
THEME_BR_MAGENTA="#ff55ff"
THEME_BR_CYAN="#55ffff"
THEME_BR_WHITE="#ffffff"
