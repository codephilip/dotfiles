# =========================================================
# Matrix
#
# Hand-tuned rather than taken from Ghostty. Its bundled "Matrix" has
# a foreground of #426644 -- too dim to read -- and the CRT-style
# themes are monochrome, so a deletion and an addition in a diff are
# the same colour. Here everything is green EXCEPT the colours that
# carry meaning: red, yellow and the teal blue stay distinct.
#
# Neovim: mini.base16, built from this file. bat/delta use `ansi`, which takes
# its colours from the terminal, so they match exactly.
# =========================================================

THEME_NAME="matrix"
THEME_LABEL="Matrix"
THEME_BLURB="phosphor green on black, real red and amber for status"

# --- Tool-specific theme names ---------------------------
THEME_BAT="ansi"
THEME_NVIM="matrix"
THEME_LUALINE="auto"

# --- Core ------------------------------------------------
THEME_BG="#030a05"
THEME_FG="#7ef29d"
THEME_BG_HL="#0d2214"
THEME_SELECTION="#0f3d1f"
THEME_CURSOR="#39ff6a"
THEME_CURSOR_TEXT="#030a05"

# --- Semantic --------------------------------------------
THEME_GREY="#3f7a50"        # comments, autosuggestions, dim UI
THEME_ORANGE="#f5a623"      # prompt command timer
THEME_ACCENT="#39ff6a"      # prompt git branch

# --- Prompt segment surfaces (dark: opaque cells over the blur)
THEME_SURFACE="#0d2214"
THEME_SURFACE_ALT="#16341f"

# --- ANSI normal -----------------------------------------
THEME_BLACK="#0a140d"
THEME_RED="#e0474c"
THEME_GREEN="#39d353"
THEME_YELLOW="#d4c94a"
THEME_BLUE="#2a9d7a"
THEME_MAGENTA="#5fd38d"
THEME_CYAN="#4fd1c5"
THEME_WHITE="#8fd9a2"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#2f5a3a"
THEME_BR_RED="#ff5f5f"
THEME_BR_GREEN="#6bff8f"
THEME_BR_YELLOW="#f2e86d"
THEME_BR_BLUE="#40c9a2"
THEME_BR_MAGENTA="#8affb3"
THEME_BR_CYAN="#7fffd4"
THEME_BR_WHITE="#d4ffe0"

# --- Neovim (mini.base16) ---------------------------------
# base08 colours variables in base16, not just deletions; green keeps
# the code in the Matrix look. Diff deletions use the red above.
THEME_BASE16_08="#8affb3"
