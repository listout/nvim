-- Always yank/paste through the system clipboard.
vim.opt.clipboard = "unnamedplus"

-- Over SSH (or with no local display server) there's no wl-copy/xclip that
-- can reach *our* desktop, so send yanks to the local terminal via OSC 52.
-- This also works inside tmux as long as tmux has `set-clipboard on`.
local remote = vim.env.SSH_CONNECTION or vim.env.SSH_TTY or vim.env.SSH_CLIENT
local no_display = not vim.env.WAYLAND_DISPLAY and not vim.env.DISPLAY

if remote or no_display then
	local osc52 = require("vim.ui.clipboard.osc52")

	-- Many terminals (Alacritty by default) allow OSC 52 copy but not paste,
	-- and a paste query would just hang. Paste from nvim's own register
	-- instead; use the terminal's paste (Ctrl-Shift-V) for outside text.
	local function paste()
		return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
	end

	vim.g.clipboard = {
		name = "osc52",
		copy = {
			["+"] = osc52.copy("+"),
			["*"] = osc52.copy("*"),
		},
		paste = {
			["+"] = paste,
			["*"] = paste,
		},
	}
end
