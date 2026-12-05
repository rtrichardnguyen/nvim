return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		lazy = false,
		opts = {
			flavour = "mocha", -- matches kitty's colors
			transparent_background = true, -- let kitty's opacity + picom blur show through
			float = { transparent = true },
			integrations = { neotree = true },
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin")
		end,
	},
}
