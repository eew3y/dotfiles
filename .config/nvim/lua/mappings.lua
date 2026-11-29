require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("i", "jk", "<ESC>")
map("x", "p", '"_dP', { noremap = true, silent = true })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")


-- Розумний тогл для nvim-tree
map("n", "<leader>e", function()
  local nvimtree = require("nvim-tree.api")
  local view = require("nvim-tree.view")

  if view.is_visible() then
    -- Якщо ми зараз у вікні nvim-tree — закриваємо його
    if vim.api.nvim_get_current_win() == view.get_winnr() then
      nvimtree.tree.close()
    else
      -- Якщо дерево відкрите, але ми в коді — фокусуємось на ньому
      nvimtree.tree.focus()
    end
  else
    -- Якщо дерево закрите — відкриваємо
    nvimtree.tree.open()
  end
end, { desc = "nvimtree smart toggle/focus" })
