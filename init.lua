-- bootstrap lazy.nvim, LazyVim and your plugins
if vim.fn.has("win32") == 1 and vim.env.TMUX_PANE then
	local function set_title(title)
		vim
			.system({
				"psmux",
				"select-pane",
				"-t",
				vim.env.TMUX_PANE,
				"-T",
				title,
			})
			:wait()
	end

	vim.api.nvim_create_autocmd("VimEnter", {
		callback = function()
			set_title("nvim")
		end,
	})

	vim.api.nvim_create_autocmd("VimLeavePre", {
		callback = function()
			set_title("")
		end,
	})
end
require("config.lazy")
