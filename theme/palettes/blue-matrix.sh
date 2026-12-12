# =========================================================
# Blue Matrix
#
# Electric blue text with neon-green accents. ANSI values are verbatim
# from Ghostty's bundled "Blue Matrix". Its selection is a pale
# #c1deff with black text -- a white bar over the blur -- so it is a
# dark steel blue here. Bright blue (#6871ff) is indigo, so the prompt
# uses the normal electric blue.
#
# Neovim: cyberdream. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="blue-matrix"
THEME_LABEL="Blue Matrix"
THEME_BLURB="electric blue and neon green on graphite"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="blue-matrix"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#101116"
THEME_FG="#00a2ff"
THEME_BG_HL="#1a1d29"
THEME_SELECTION="#1f3b5c"
THEME_CURSOR="#76ff9f"
THEME_CURSOR_TEXT="#101116"

# --- Semantic --------------------------------------------
THEME_GREY="#686868"        # comments, autosuggestions, dim UI
THEME_ORANGE="#ff9e40"      # prompt command timer
THEME_ACCENT="#d57bff"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#1a1d29"
THEME_SURFACE_ALT="#262a3a"

# --- Prompt overrides --------------------------------------
# gen-starship.py derives prompt colours from the BR_* slots;
# these replace the ones that do not read well as text.
THEME_PROMPT_BLUE="#00b0ff"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#101116"
THEME_RED="#ff5680"
THEME_GREEN="#00ff9c"
THEME_YELLOW="#fffc58"
THEME_BLUE="#00b0ff"
THEME_MAGENTA="#d57bff"
THEME_CYAN="#76c1ff"
THEME_WHITE="#c7c7c7"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#686868"
THEME_BR_RED="#ff6e67"
THEME_BR_GREEN="#5ffa68"
THEME_BR_YELLOW="#fffc67"
THEME_BR_BLUE="#6871ff"
THEME_BR_MAGENTA="#d682ec"
THEME_BR_CYAN="#60fdff"
THEME_BR_WHITE="#ffffff"
