vim.pack.add({
	{ src = "https://github.com/sschleemilch/slimline.nvim" },
	{ src = "https://github.com/vague-theme/vague.nvim" },
	{ src = "https://github.com/oskarnurm/koda.nvim" },
})

require("koda").setup({
	transparent = true,
	auto = true,
	cache = true,
	styles = {
		functions = { bold = true },
		keywords = {},
		comments = { italic = true },
		strings = {},
		constants = {},
	},

	colors = {
		bg = "#101010",
		fg = "#b0b0b0",
		dim = "#000000",
		line = "#272727",
		keyword = "#777777",
		comment = "#50585d",
		border = "#ffffff",
		emphasis = "#ffffff",
		func = "#ffffff",
		string = "#ffffff",
		char = "#ffffff",
		const = "#d9ba73",
		highlight = "#458ee6",
		info = "#2f9bff",
		success = "#2fd45a",
		warning = "#ffb020",
		danger = "#ff3b3b",
	},
})

require("vague").setup({
	transparent = true,
})

vim.cmd("colorscheme koda")

require("slimline").setup({
	style = "fg",
	components = {
		left = { "mode", "path", "git" },
		center = {},
	},
})
