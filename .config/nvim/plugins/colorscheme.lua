-- I use craftzdog's theme. Please visit his github profile or theme (https://github.com/craftzdog/solarized-osaka.nvim?tab=readme-ov-file)
return {
	{
		"craftzdog/solarized-osaka.nvim",
		branch = "osaka",
		lazy = true,
		priority = 1000,
		opts = function()
			return {
				transparent = true,
			}
		end,
	},
}
