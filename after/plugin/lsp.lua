local optional = require("inaki.optional")
vim.keymap.set("n", "<leader>vws", vim.lsp.buf.workspace_symbol,
	{ desc = "Search workspace symbols" })
vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float,
	{ desc = "Show diagnostic" })
vim.keymap.set("n", "<leader>vca", vim.lsp.buf.code_action,
	{ desc = "Show code actions" })
vim.keymap.set("n", "<leader>vrr", vim.lsp.buf.references,
	{ desc = "Find references" })
vim.keymap.set("n", "<leader>vrn", vim.lsp.buf.rename,
	{ desc = "Rename symbol" })

local cmp = optional.require("cmp")
local cmp_lsp = optional.require("cmp_nvim_lsp")
local mason = optional.require("mason")
local mason_lspconfig = optional.require("mason-lspconfig")
if not cmp or not cmp_lsp or not mason or not mason_lspconfig then
	return
end

mason.setup()

local servers = { "rust_analyzer" }
local has_node = vim.fn.executable("node") == 1
local has_npm = vim.fn.executable("npm") == 1
if has_node and has_npm then
	table.insert(servers, "ts_ls")
else
	vim.notify(
		"Skipping ts_ls: install Node.js and npm, then restart Neovim.",
		vim.log.levels.WARN
	)
end

mason_lspconfig.setup({
	ensure_installed = servers,
	automatic_enable = false,
})

local cmp_select = { behavior = cmp.SelectBehavior.Select }
cmp.setup({
	snippet = {
		expand = function(args)
			require("luasnip").lsp_expand(args.body)
		end,
	},
	mapping = {
		["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
		["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
		["<C-y>"] = cmp.mapping.confirm({ select = true }),
		["<C-Space>"] = cmp.mapping.complete(),
	},
	sources = cmp.config.sources({
		{ name = "nvim_lsp" },
		{ name = "luasnip" },
	}, {
		{ name = "buffer" },
		{ name = "path" },
		{ name = "nvim_lua" },
	}),
})

local function on_attach(_, bufnr)
	local opts = { buffer = bufnr, remap = false }

	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
	vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
	vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help, opts)
end

local capabilities = cmp_lsp.default_capabilities()
for _, server in ipairs(servers) do
	vim.lsp.config(server, {
		capabilities = capabilities,
		on_attach = on_attach,
	})
end
vim.lsp.enable(servers)

vim.diagnostic.config({
	virtual_text = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "E",
			[vim.diagnostic.severity.WARN] = "W",
			[vim.diagnostic.severity.HINT] = "H",
			[vim.diagnostic.severity.INFO] = "I",
		},
	},
})
