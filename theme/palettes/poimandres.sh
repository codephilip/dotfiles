# =========================================================
# Poimandres
#
# Cool slate with mint and ice blue. ANSI values are from Ghostty's
# bundled "Poimandres" except bright black, which there equals the
# foreground (#a6accd) -- every grey/dim element would read as normal
# text. It is the scheme's own darker grey here, and the selection
# (#a6accd with white text) is darkened the same way.
#
# Neovim: poimandres. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="poimandres"
THEME_LABEL="Poimandres"
THEME_BLURB="mint, ice blue and pink on cool slate"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="poimandres"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#1b1e28"
THEME_FG="#a6accd"
THEME_BG_HL="#252b37"
THEME_SELECTION="#303340"
THEME_CURSOR="#ffffff"
THEME_CURSOR_TEXT="#1b1e28"

# --- Semantic --------------------------------------------
THEME_GREY="#767c9d"        # comments, autosuggestions, dim UI
THEME_ORANGE="#fffac2"      # prompt command timer
THEME_ACCENT="#fcc5e9"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#252b37"
THEME_SURFACE_ALT="#303340"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#1a1e28"
THEME_RED="#d0679d"
THEME_GREEN="#5de4c7"
THEME_YELLOW="#fffac2"
THEME_BLUE="#89ddff"
THEME_MAGENTA="#fcc5e9"
THEME_CYAN="#add7ff"
THEME_WHITE="#ffffff"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#506477"
THEME_BR_RED="#d0679d"
THEME_BR_GREEN="#5de4c7"
THEME_BR_YELLOW="#fffac2"
THEME_BR_BLUE="#add7ff"
THEME_BR_MAGENTA="#fae4fc"
THEME_BR_CYAN="#89ddff"
THEME_BR_WHITE="#ffffff"
