local map = vim.keymap.set

-- Pliki
map("n", "<leader>w", "<cmd>write<cr>")
map("n", "<leader>q", "<cmd>quit<cr>")

-- Wyszukiwanie
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>")

-- Git
map("n", "<leader>gg", "<cmd>Git<cr>")

-- Terminal
map("n", "<leader>t", "<cmd>terminal<cr>")
map("t", "<Esc><Esc>", "<C-\\><C-n>")

-- Diagnostyka LSP
map("n", "<leader>d", vim.diagnostic.open_float)
map("n", "[d", vim.diagnostic.goto_prev)
map("n", "]d", vim.diagnostic.goto_next)

-- Diagnostyka
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>")
map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>")

-- Formatowanie
map("n", "<leader>f", function()
    local ft = vim.bo.filetype

    if ft == "json" then
        vim.cmd("%!jq .")
    elseif ft == "sh" then
        vim.cmd("silent !shfmt -w %")
        vim.cmd("edit!")
    else
        vim.lsp.buf.format({ async = true })
    end
end, { desc = "Format buffer" })

-- Markdown
map("n", "<leader>mp", "<cmd>RenderMarkdown toggle<cr>",
  { desc = "Markdown: toggle rendering" })

map("n", "<leader>ms", "<cmd>write<cr>",
  { desc = "Markdown: save" })

  -- Okna
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })
map("n", "<leader>se", "<C-w>=", { desc = "Equal window sizes" })
map("n", "<leader>sx", "<cmd>close<cr>", { desc = "Close split" })
