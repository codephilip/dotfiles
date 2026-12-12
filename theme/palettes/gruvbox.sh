# =========================================================
# Gruvbox Dark (hard)
#
# Warm retro earth tones -- amber, olive, rust -- on charcoal.
# Upstream: morhetz/gruvbox, nvim port ellisonleao/gruvbox.nvim.
# ANSI values are taken verbatim from Ghostty's bundled
# "Gruvbox Dark Hard" theme so the terminal and everything that
# derives from this file agree exactly.
#
# The hard contrast (bg0_h #1d2021) is chosen over medium
# (#282828) because it sits closest to the other themes'
# near-black backgrounds, which keeps the 0.86 opacity + blur
# reading the same across a switch.
# =========================================================

THEME_NAME="gruvbox"
THEME_LABEL="Gruvbox Dark"
THEME_BLURB="warm retro amber and olive on charcoal"

# --- Tool-specific theme names ---------------------------
THEME_BAT="gruvbox-dark"          # bat built-in
THEME_NVIM="gruvbox"
THEME_LUALINE="gruvbox"

# --- Core ------------------------------------------------
THEME_BG="#1d2021"                # bg0_h
THEME_FG="#ebdbb2"                # fg1
THEME_BG_HL="#3c3836"             # bg1, fzf bg+
THEME_SELECTION="#665c54"         # bg3, as Ghostty's bundled theme
THEME_CURSOR="#ebdbb2"
THEME_CURSOR_TEXT="#1d2021"

# --- Semantic --------------------------------------------
THEME_GREY="#928374"              # gray
THEME_ORANGE="#fe8019"            # bright orange, prompt command timer
THEME_ACCENT="#d3869b"            # bright purple, prompt git branch --
                                  # keeps the branch in the purple
                                  # family as in the other themes

# --- Prompt segment surfaces -----------------------------
# Dark on purpose: these are opaque cells over the blur (see
# tokyonight.sh). bg1 and bg2, adjacent so the separator shows.
THEME_SURFACE="#3c3836"           # bg1, path segment
THEME_SURFACE_ALT="#504945"       # bg2, git segment

# --- ANSI normal -----------------------------------------
THEME_BLACK="#1d2021"
THEME_RED="#cc241d"
THEME_GREEN="#98971a"
THEME_YELLOW="#d79921"
THEME_BLUE="#458588"
THEME_MAGENTA="#b16286"
THEME_CYAN="#689d6a"
THEME_WHITE="#a89984"

# --- ANSI bright -----------------------------------------
THEME_BR_BLACK="#928374"
THEME_BR_RED="#fb4934"
THEME_BR_GREEN="#b8bb26"
THEME_BR_YELLOW="#fabd2f"
THEME_BR_BLUE="#83a598"
THEME_BR_MAGENTA="#d3869b"
THEME_BR_CYAN="#8ec07c"
THEME_BR_WHITE="#ebdbb2"
