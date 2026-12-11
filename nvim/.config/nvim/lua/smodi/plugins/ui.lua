add({
    { src = gh("nuvic/flexoki-nvim"), name = "flexoki" },
    {
        src = gh("smart-splits-nvim/smart-splits.nvim"),
        version = vim.version.range("3"),
    },
    gh("smart-splits-nvim/backend-tmux"),
    gh("rawnly/smart-splits-backend-rex"),
})

vim.opt.background = "dark"

vim.cmd.colorscheme("flexoki")

require("smart-splits").setup({
    mux = {
        backend = vim.env.REX_BLOCK and "smart-splits-backend-rex"
            or "smart-splits-backend-tmux",
    },
})

-- recommended mappings
-- resizing splits
-- these keymaps will also accept a range,
-- for example `10<A-h>` will `resize_left` by `(10 * config.default_amount)`
map("n", "<A-h>", require("smart-splits").resize_left)
map("n", "<A-j>", require("smart-splits").resize_down)
map("n", "<A-k>", require("smart-splits").resize_up)
map("n", "<A-l>", require("smart-splits").resize_right)
-- moving between splits
map("n", "<C-h>", require("smart-splits").move_cursor_left)
map("n", "<C-j>", require("smart-splits").move_cursor_down)
map("n", "<C-k>", require("smart-splits").move_cursor_up)
map("n", "<C-l>", require("smart-splits").move_cursor_right)
-- swapping buffers between windows
map("n", "<leader><leader>h", require("smart-splits").swap_buf_left)
map("n", "<leader><leader>j", require("smart-splits").swap_buf_down)
map("n", "<leader><leader>k", require("smart-splits").swap_buf_up)
map("n", "<leader><leader>l", require("smart-splits").swap_buf_right)
