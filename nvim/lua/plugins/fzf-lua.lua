-- =========================================================
-- fzf-lua — the main way you'll move around a codebase
-- Uses the fzf, ripgrep, fd and bat binaries already on your PATH.
-- =========================================================

return {
  "ibhagwan/fzf-lua",
  cmd = "FzfLua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    { "default-title" }, -- profile: titled windows rather than inline prompts
    winopts = {
      height = 0.85,
      width = 0.85,
      preview = {
        default = "bat",
        layout = "flex", -- side-by-side when wide, stacked when narrow
        flip_columns = 160,
        scrollbar = "float",
      },
    },
    -- The leading `true` keeps fzf-lua's defaults and layers these on top.
    -- Without it each table REPLACES the defaults, which silently dropped
    -- <S-Up>/<S-Down> preview scrolling. That matters because <C-d>/<C-u>
    -- below only drive the builtin previewer, and files/grep/buffers/LSP
    -- all preview through bat (fzf's own previewer) instead.
    keymap = {
      builtin = {
        true,
        ["<C-/>"] = "toggle-help",
        ["<C-u>"] = "preview-page-up",
        ["<C-d>"] = "preview-page-down",
      },
      fzf = {
        true,
        ["ctrl-q"] = "select-all+accept", -- dump all matches into quickfix
        ["ctrl-u"] = "unix-line-discard",
      },
    },
    files = {
      cwd_prompt = false,
      fd_opts = [[--color=never --type f --hidden --follow --exclude .git]],
    },
    grep = {
      rg_opts = "--column --line-number --no-heading --color=always --smart-case "
        .. "--hidden --glob=!.git/ --max-columns=512",
    },
    lsp = {
      -- Jump straight there when a symbol has exactly one definition.
      jump1 = true,
      includeDeclaration = false,
      symbols = { symbol_style = 1 },
    },
  },
  keys = {
    -- Find ----------------------------------------------------------------
    { "<leader><leader>", "<cmd>FzfLua files<cr>", desc = "Find files" },
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
    { "<leader>fg", "<cmd>FzfLua git_files<cr>", desc = "Find git files" },
    { "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recent files" },
    { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
    { "<leader>fc", function() require("fzf-lua").files({ cwd = vim.fn.stdpath("config") }) end,
      desc = "Find in nvim config" },

    -- Neovim-only colorscheme, this session only. `theme pick` in the
    -- shell is the one that changes Ghostty and the prompt as well.
    -- FzfLua's own `colorschemes` lists only plugins already loaded, and
    -- the theme plugins are lazy, so collect every colors/ file on disk;
    -- :colorscheme then makes lazy.nvim load the plugin that owns it.
    { "<leader>uC", function()
        local seen, names = {}, {}
        local files = vim.fn.globpath(vim.fn.stdpath("data") .. "/lazy/*", "colors/*", false, true)
        vim.list_extend(files, vim.fn.globpath(vim.env.VIMRUNTIME, "colors/*", false, true))
        for _, f in ipairs(files) do
          local n = vim.fn.fnamemodify(f, ":t:r")
          if not seen[n] then seen[n] = true; table.insert(names, n) end
        end
        table.sort(names)
        require("fzf-lua").fzf_exec(names, {
          prompt = "Colorscheme (nvim only)> ",
          actions = { ["default"] = function(sel) if sel[1] then vim.cmd.colorscheme(sel[1]) end end },
        })
      end, desc = "Colorscheme picker (nvim only, this session)" },

    -- Search --------------------------------------------------------------
    { "<leader>/", "<cmd>FzfLua live_grep<cr>", desc = "Grep (live)" },
    { "<leader>sg", "<cmd>FzfLua live_grep<cr>", desc = "Grep (live)" },
    { "<leader>sw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word under cursor" },
    { "<leader>sw", "<cmd>FzfLua grep_visual<cr>", mode = "v", desc = "Grep selection" },
    { "<leader>sb", "<cmd>FzfLua lgrep_curbuf<cr>", desc = "Grep current buffer" },
    { "<leader>sh", "<cmd>FzfLua helptags<cr>", desc = "Help pages" },
    { "<leader>sk", "<cmd>FzfLua keymaps<cr>", desc = "Keymaps" },
    { "<leader>sm", "<cmd>FzfLua marks<cr>", desc = "Marks" },
    { "<leader>sj", "<cmd>FzfLua jumps<cr>", desc = "Jumplist" },
    { "<leader>sq", "<cmd>FzfLua quickfix<cr>", desc = "Quickfix list" },
    { "<leader>sr", "<cmd>FzfLua resume<cr>", desc = "Resume last picker" },
    { "<leader>s:", "<cmd>FzfLua command_history<cr>", desc = "Command history" },
    { "<leader>sd", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "Workspace diagnostics" },

    -- Git -----------------------------------------------------------------
    { "<leader>gc", "<cmd>FzfLua git_commits<cr>", desc = "Git commits (repo)" },
    { "<leader>gC", "<cmd>FzfLua git_bcommits<cr>", desc = "Git commits (buffer)" },
    { "<leader>gs", "<cmd>FzfLua git_status<cr>", desc = "Git status" },
    -- Branch switching lives in lazygit (<leader>gg); <leader>gB is gitsigns
    -- blame-buffer. Use :FzfLua git_branches if you want the picker.
  },
  config = function(_, opts)
    local fzf = require("fzf-lua")
    fzf.setup(opts)
    -- Route vim.ui.select (code actions, etc.) through fzf.
    fzf.register_ui_select()
  end,
}
