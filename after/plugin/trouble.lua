if not require("inaki.optional").require("trouble") then
	return
end

vim.keymap.set("n", "<leader>xq", "<cmd>TroubleToggle quickfix<cr>",
	{silent = true, noremap = true}
)
