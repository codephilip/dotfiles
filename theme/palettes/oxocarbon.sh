# =========================================================
# Oxocarbon
#
# IBM Carbon. Ghostty's bundled "Oxocarbon" scrambles the ANSI slots
# (its red is cyan, its green blue, its yellow pink), which breaks
# every red/green signal -- diffs, git status, test output. The ANSI
# values here are Ghostty's "Carbonfox" instead: the same Carbon
# palette, correctly mapped. Neovim uses oxocarbon.nvim.
#
# Neovim: oxocarbon. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="oxocarbon"
THEME_LABEL="Oxocarbon"
THEME_BLURB="IBM Carbon greys with cyan, blue and pink"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="oxocarbon"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#161616"
THEME_FG="#f2f4f8"
THEME_BG_HL="#262626"
THEME_SELECTION="#393939"
THEME_CURSOR="#f2f4f8"
THEME_CURSOR_TEXT="#161616"

# --- Semantic --------------------------------------------
THEME_GREY="#6f6f6f"        # comments, autosuggestions, dim UI
THEME_ORANGE="#ff7eb6"      # prompt command timer
THEME_ACCENT="#be95ff"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#262626"
THEME_SURFACE_ALT="#393939"

# --- Prompt overrides --------------------------------------
# gen-starship.py derives prompt colours from the BR_* slots;
# these replace the ones that do not read well as text.
THEME_PROMPT_YELLOW="#ffe97b"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#282828"
THEME_RED="#ee5396"
THEME_GREEN="#25be6a"
THEME_YELLOW="#08bdba"
THEME_BLUE="#78a9ff"
THEME_MAGENTA="#be95ff"
THEME_CYAN="#33b1ff"
THEME_WHITE="#dfdfe0"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#484848"
THEME_BR_RED="#f16da6"
THEME_BR_GREEN="#46c880"
THEME_BR_YELLOW="#2dc7c4"
THEME_BR_BLUE="#8cb6ff"
THEME_BR_MAGENTA="#c8a5ff"
THEME_BR_CYAN="#52bdff"
THEME_BR_WHITE="#e4e4e5"
