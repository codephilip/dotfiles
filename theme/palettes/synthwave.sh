# =========================================================
# Synthwave '84
#
# Synthwave '84 colours. Based on Ghostty's "Synthwave Everything",
# with one fix: that theme sets ANSI 0 and 8 (black, bright black) to
# white, which turns every dim/grey UI element -- autosuggestions,
# comments, git's untracked marker -- bright white. They are set to
# the scheme's own background-dark and comment colours here.
#
# Neovim: fluoromachine. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="synthwave"
THEME_LABEL="Synthwave '84"
THEME_BLURB="neon pink, mint and gold on purple dusk"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="synthwave"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#2a2139"
THEME_FG="#f0eff1"
THEME_BG_HL="#34294f"
THEME_SELECTION="#463465"
THEME_CURSOR="#72f1b8"
THEME_CURSOR_TEXT="#1a1a1a"

# --- Semantic --------------------------------------------
THEME_GREY="#848bbd"        # comments, autosuggestions, dim UI
THEME_ORANGE="#f88414"      # prompt command timer
THEME_ACCENT="#ff7edb"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#34294f"
THEME_SURFACE_ALT="#463465"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#241b2f"
THEME_RED="#fe4450"
THEME_GREEN="#72f1b8"
THEME_YELLOW="#fede5d"
THEME_BLUE="#36f9f6"
THEME_MAGENTA="#c792ea"
THEME_CYAN="#f772e0"
THEME_WHITE="#f0eff1"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#848bbd"
THEME_BR_RED="#f97e72"
THEME_BR_GREEN="#72f1b8"
THEME_BR_YELLOW="#fff951"
THEME_BR_BLUE="#36f9f6"
THEME_BR_MAGENTA="#e1acff"
THEME_BR_CYAN="#f92aad"
THEME_BR_WHITE="#fefefe"
