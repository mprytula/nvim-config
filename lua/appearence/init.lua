require("appearence.status-line")
require("appearence.dashboard")
local kanagawa = require("kanagawa")

kanagawa.setup({
	transparent = true,
	colors = {
		theme = {
			all = {
				ui = {
					bg_gutter = "none",
				},
			},
		},
	},
	overrides = function(colors)
		local theme = colors.theme
		return {
			-- 🍜 Pmenu (completion menu) overrides
			-- Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
			-- PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
			-- PmenuSbar = { bg = theme.ui.bg_m1 },
			Pmenu = { fg = theme.ui.shade0, bg = "NONE" },
			PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
			PmenuSbar = { bg = theme.ui.bg_m1 },
			PmenuThumb = { bg = theme.ui.bg_p2 }, -- PmenuThumb = { bg = theme.ui.bg_p2 },

			-- Transparent floating windows
			NormalFloat = { bg = "none" },
			FloatBorder = { bg = "none" },
			FloatTitle = { bg = "none" },

			-- Save an hlgroup with dark background and dimmed foreground
			-- so that you can use it where your still want darker windows.
			-- E.g.: autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
			NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },

			-- Popular plugins that open floats will link to NormalFloat by default;
			-- set their background accordingly if you wish to keep them dark and borderless
			LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
			MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
		}
	end,
})

vim.cmd("colorscheme kanagawa")

-- Remove Telescope Baclground
require("telescope").setup({
	defaults = {
		winblend = 20, -- adjust this for background transparency
		borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
		border = true,
	},
})

local set_hl = vim.api.nvim_set_hl

set_hl(0, "TelescopeNormal", { bg = "NONE" })
set_hl(0, "TelescopeBorder", { bg = "NONE", fg = "#aaaaaa" })
set_hl(0, "TelescopePromptNormal", { bg = "NONE" })
set_hl(0, "TelescopePromptBorder", { bg = "NONE", fg = "#C0A36E" })
set_hl(0, "TelescopeResultsNormal", { bg = "NONE" })
set_hl(0, "TelescopeResultsBorder", { bg = "NONE", fg = "#aaaaff" })
set_hl(0, "TelescopePreviewNormal", { bg = "NONE" })
set_hl(0, "TelescopePreviewBorder", { bg = "NONE", fg = "#aaffaa" })

-- Statusline
set_hl(0, "StatusLine", { bg = "NONE", fg = "#DCD7BA" })
set_hl(0, "StatusLineNC", { bg = "NONE", fg = "#54546D" })
-- Other sections with soft Kanagawa elegance~ ✨
set_hl(0, "MiniStatuslineDevinfo", { bg = "NONE", fg = "#aaccbb" })
set_hl(0, "MiniStatuslineFilename", { bg = "NONE", fg = "#DCD7BA" })
set_hl(0, "MiniStatuslineFileinfo", { bg = "NONE", fg = "#C0A36E" })
set_hl(0, "MiniStatuslineInactive", { bg = "NONE", fg = "#54546D" })
