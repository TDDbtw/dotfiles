-- vim-fugitive needs no setup; gitsigns is installed via packer.lua
local ok, gitsigns = pcall(require, "gitsigns")
if ok then
  gitsigns.setup()
  vim.keymap.set("n", "<leader>MM", ":Gitsigns preview_hunk<CR>", {})
  -- vim.keymap.set("n", "<leader>gt", ":Gitsigns preview_hunk<CR>", {})
end
