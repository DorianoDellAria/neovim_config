-- Plugin that show pending keybinds
return {
	"folke/which-key.nvim",
	dependencies = { "echasnovski/mini.icons" },
	config = function()
		-- document existing key chains
		require("which-key").add({
			{ "<leader>g", group = "[G]it" },
			{ "<leader>r", group = "[R]ename" },
			{ "<leader>s", group = "[S]earch" },
			{ "<leader>w", group = "[W]orkspace" },
			{ "<leader>o", group = "[O]pen" },
			{ "<leader>v", group = "[V]env" },
			{ "<leader>b", group = "[B]uffer" },
			{ "<leader>u", group = " Notification" },
			-- Native multicursor (Nvim 0.13)
			{ "Q", desc = "Multicursor: toggle", mode = { "n", "x" } },
			{ "zq", desc = "Multicursor: place at motion", mode = { "n", "x" } },
			{ "q=", desc = "Multicursor: toggle follow mode" },
			{ "gQ", desc = "Multicursor: restore previous" },
			{ "]C", desc = "Multicursor: next cursor" },
			{ "[C", desc = "Multicursor: previous cursor" },
		})
	end,
}
