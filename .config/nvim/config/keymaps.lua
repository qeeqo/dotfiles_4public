-- c++ keymap to run
vim.api.nvim_set_keymap("n", "<leader>r", "!g++ % -std=c++20 -o %:r && ./%:r<CR>", { noremap = true, silent = true })

-- copy relative path
vim.api.nvim_set_keymap("n", "<space>bc", ":let @+ = expand('%')<CR>", { noremap = true, silent = true })
-- copy relative path with cursor position & line no
vim.keymap.set("v", "<space>bc", function()
	vim.fn.setreg("+", vim.fn.expand("%") .. ":" .. vim.fn.line(".") .. ":" .. vim.fn.col("."))
end, { noremap = true, silent = true })

-- telecsope-file-browser
vim.keymap.set("n", "<space>sp", ":Telescope file_browser<CR>")
vim.keymap.set("n", "<space>sf", ":Telescope file_browser path=%:p:h select_buffer=true<CR>")

-- telescope flutter-tools.nvim commands
vim.keymap.set("n", "<leader>r", require("telescope").extensions.flutter.commands, { desc = "Flutter Commands" })
