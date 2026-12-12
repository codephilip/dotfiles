# =========================================================
# Cyberdyne
#
# Green-screen text on deep cobalt. ANSI values are verbatim from
# Ghostty's bundled "Cyberdyne". Its bright colours are pastels close
# to white, so the prompt uses the saturated THEME_PROMPT_* values
# below instead of deriving from the bright slots.
#
# Neovim: cyberdream. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="cyberdyne"
THEME_LABEL="Cyberdyne"
THEME_BLURB="terminal green on deep cobalt"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="cyberdyne"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#151144"
THEME_FG="#00ff92"
THEME_BG_HL="#232066"
THEME_SELECTION="#454d96"
THEME_CURSOR="#00ff9c"
THEME_CURSOR_TEXT="#151144"

# --- Semantic --------------------------------------------
THEME_GREY="#7a78b8"        # comments, autosuggestions, dim UI
THEME_ORANGE="#ffb35c"      # prompt command timer
THEME_ACCENT="#ff90fe"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#232066"
THEME_SURFACE_ALT="#2f2b80"

# --- Prompt overrides --------------------------------------
# gen-starship.py derives prompt colours from the BR_* slots;
# these replace the ones that do not read well as text.
THEME_PROMPT_BLUE="#4aa8ff"
THEME_PROMPT_CYAN="#6bffdd"
THEME_PROMPT_GREEN="#00ff92"
THEME_PROMPT_YELLOW="#ffd75f"
THEME_PROMPT_RED="#ff8373"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#080808"
THEME_RED="#ff8373"
THEME_GREEN="#00c172"
THEME_YELLOW="#d2a700"
THEME_BLUE="#0071cf"
THEME_MAGENTA="#ff90fe"
THEME_CYAN="#6bffdd"
THEME_WHITE="#f1f1f1"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#484848"
THEME_BR_RED="#ffc4be"
THEME_BR_GREEN="#d6fcba"
THEME_BR_YELLOW="#fffed5"
THEME_BR_BLUE="#c2e3ff"
THEME_BR_MAGENTA="#ffb2fe"
THEME_BR_CYAN="#e6e7fe"
THEME_BR_WHITE="#ffffff"
