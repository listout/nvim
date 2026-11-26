-----------------------------------------------------------
-- Define keymaps of Neovim and installed plugins.
-----------------------------------------------------------

local function map(mode, lhs, rhs, opts)
	local options = { noremap = true, silent = true }
	if opts then
		options = vim.tbl_extend('force', options, opts)
	end
	vim.keymap.set(mode, lhs, rhs, options)
end

-----------------------------------------------------------
-- Neovim shortcuts
-----------------------------------------------------------

-- Disable arrow keys
map('', '<up>', '<nop>')
map('', '<down>', '<nop>')
map('', '<left>', '<nop>')
map('', '<right>', '<nop>')

-- Reload configuration without restart nvim
map('n', '<leader>r', ':so %<CR>')

-- Toggle comment (NERDCommenter-style), backed by built-in gc/gcc
map('n', '<leader>c<space>', 'gcc', { remap = true })
map('x', '<leader>c<space>', 'gc', { remap = true })

-- Change split orientation
map('n', '<leader>tk', '<C-w>t<C-w>K') -- change vertical to horizontal
map('n', '<leader>th', '<C-w>t<C-w>H') -- change horizontal to vertical

map('n', '<M-j>', ':resize -2<CR>')
map('n', '<M-k>', ':resize +2<CR>')
map('n', '<M-l>', ':vertical resize -2<CR>')
map('n', '<M-h>', ':vertical resize +2<CR>')

map('t', '<C-w>', '<C-\\><C-n><C-w>')

map('n', '<leader>B', ':Buffers<CR>') -- FZF show open buffers
map('n', '<leader>F', ':Files<CR>')   -- FZF show files
map('n', '<leader>A', ':RG<CR>')      -- FZF call ripgrep, relaunch ripgrep on every keystroke
map('n', '<leader>C', ':Commits<CR>') -- FZF show git commits
map('n', '<leader>M', ':Maps<CR>')    -- FZF show normal mode mappings

map('n', '<leader>E', ':NvimTreeToggle<CR>')

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }
keymap("i", "<c-j>", "<cmd>lua require'luasnip'.jump(1)<CR>", opts)
keymap("s", "<c-j>", "<cmd>lua require'luasnip'.jump(1)<CR>", opts)
keymap("i", "<c-k>", "<cmd>lua require'luasnip'.jump(-1)<CR>", opts)
keymap("s", "<c-k>", "<cmd>lua require'luasnip'.jump(-1)<CR>", opts)

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float)
-- [d / ]d are default mappings; make them open a float after jumping.
-- (Border comes from 'winborder'.)
vim.diagnostic.config({
	jump = {
		on_jump = function(diagnostic, bufnr)
			if not diagnostic then
				return
			end
			vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false, source = true })
		end,
	},
})
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist)
