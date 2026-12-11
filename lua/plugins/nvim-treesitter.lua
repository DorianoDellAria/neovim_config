-- Treesitter
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	dependencies = {
		"windwp/nvim-ts-autotag",
	},
	build = ":TSUpdate",
	config = function()
		vim.defer_fn(function()
			require("nvim-treesitter").setup({
				install_dir = vim.fn.stdpath("data") .. "/site",
			})
			require("nvim-treesitter").install({
				"c",
				"cpp",
				"go",
				"html",
				"lua",
				"markdown",
				"markdown_inline",
				"python",
				"rust",
				"tsx",
				"javascript",
				"smithy",
				"typescript",
				"vimdoc",
				"vim",
				"bash",
				"yaml",
			})
			require("nvim-ts-autotag").setup({})
		end, 0)
	end,
}
