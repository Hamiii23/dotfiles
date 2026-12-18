vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

local servers = {
	"lua_ls",
	"gopls",
	"clangd",
	"ts_ls",
	"jsonls",
	"cssls",
	"html",
	"emmet_language_server",
	"tailwindcss",
	"rust_analyzer",
	"bashls",
	"yamlls",
	"prismals",
	"pyright",
}

for _, server in ipairs(servers) do
	vim.lsp.enable(server)
end

vim.diagnostic.config({
	title = false,
	underline = true,
	virtual_text = true,
	signs = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		source = "if_many",
		style = "minimal",
		border = "rounded",
		header = "",
		prefix = "",
	},
	jump = {
		on_jump = function(_, bufnr)
			vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
		end,
	},
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("my-lsp-attach", { clear = true }),
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then
			return
		end

		if client.server_capabilities.inlayHintProvider then
			vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
		end

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "Go to definition" })
		vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = args.buf, desc = "Go to references" })
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = args.buf, desc = "Hover documentation" })
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = args.buf, desc = "Rename symbol" })
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = args.buf, desc = "Code actions" })
		vim.keymap.set("n", "<leader>ih", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf }))
		end, { buffer = args.buf, desc = "Toggle inlay hints" })
	end,
})
