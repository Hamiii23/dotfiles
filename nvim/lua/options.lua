require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "cmd",
		pager = { height = 0.5 },
		dialog = { height = 0.5 },
		msg = { height = 0.5 },
	},
})

vim.opt.messagesopt:append({ "timeout:4500", "maxheight:50" })

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
	callback = function()
		vim.hl.hl_op({ higroup = "IncSearch", timeout = 200 })
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "help",
	command = "wincmd L",
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("no_auto_comment", { clear = true }),
	callback = function()
		vim.opt_local.formatoptions:remove({ "c", "r", "o" })
	end,
})

local opt = vim.opt

opt.number = true
opt.relativenumber = true
vim.opt.guicursor = ""

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.wrap = false
opt.winborder = "rounded"

opt.swapfile = false
opt.backup = false

opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
opt.undofile = true

opt.incsearch = true
opt.inccommand = "split"

opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.background = "dark"

opt.scrolloff = 8
opt.signcolumn = "yes"

opt.splitright = true
opt.splitbelow = true

opt.isfname:append("@-@")
opt.updatetime = 50
opt.colorcolumn = "80"

-- clipboard
opt.clipboard:append("unnamedplus")
opt.hlsearch = true
opt.mouse = "a"

vim.g.editorconfig = true
vim.o.exrc = true
