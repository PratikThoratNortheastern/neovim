return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		{ "creativenull/efmls-configs-nvim" },
		{ "hrsh7th/cmp-nvim-lsp" },
	},
	config = function()
		vim.lsp.handlers["$/progress"] = function() end

    require("utils.diagnostics").setup()
		require("servers")
	end,
}
