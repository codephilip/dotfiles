-- Used by `nvim-commands`: run in a headless nvim after the config has loaded,
-- print every keymap that has a description, one per line:
--   modes <tab> lhs <tab> desc
-- Lazy-loaded plugins already register their `keys` as stub maps with a desc,
-- so nothing is force-loaded here.
vim.schedule(function()
  local seen, order = {}, {}
  for _, mode in ipairs({ "n", "x", "v", "o", "i", "t" }) do
    for _, m in ipairs(vim.api.nvim_get_keymap(mode)) do
      local desc = m.desc
      if desc and desc ~= "" and not m.lhs:find("<Plug>") and not desc:find("^:help ") then
        local lhs = m.lhs:gsub(" ", "<Space>"):gsub("<lt>", "<")
        local id = lhs .. "\0" .. desc
        local short = (mode == "v") and "x" or mode
        if not seen[id] then
          seen[id] = { modes = short, lhs = lhs, desc = desc }
          table.insert(order, id)
        elseif not seen[id].modes:find(short, 1, true) then
          seen[id].modes = seen[id].modes .. short
        end
      end
    end
  end
  local lines = {}
  for _, id in ipairs(order) do
    local e = seen[id]
    table.insert(lines, e.modes .. "\t" .. e.lhs .. "\t" .. e.desc:gsub("[\t\n]", " "))
  end
  io.stdout:write(table.concat(lines, "\n") .. "\n")
  vim.cmd("qa!")
end)
