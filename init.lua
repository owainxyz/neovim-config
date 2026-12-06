-- my vim config

vim.opt.termguicolors = true

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "no"
vim.opt.laststatus = 0
vim.opt.ruler = true
vim.opt.showmode = false
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.scrolloff = 4

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 300
vim.opt.timeoutlen = 400
vim.opt.confirm = true
vim.opt.shortmess:append("I")  -- no nvim intro, we draw our own below

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", { silent = true })

-- colours
local black     = "#000000"
local blue      = "#0000ff"
local dim_blue  = "#000088"
local white     = "#ffffff"
local grey      = "#adadad"
local dark_grey = "#555555"
local pale_blue = "#7979fc"
local red       = "#a32929"

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

local hl = vim.api.nvim_set_hl

hl(0, "Normal", {fg = white, bg = black})
hl(0, "NormalFloat", {fg = grey, bg = black})
hl(0, "FloatBorder", {fg = grey, bg = black})
hl(0, "EndOfBuffer", {fg = blue, bg = black})
hl(0, "LineNr", {fg = dark_grey, bg = black})
hl(0, "CursorLineNr", {fg = white, bg = black})
hl(0, "Visual", {bg = dim_blue})
hl(0, "Search", {fg = black, bg = blue})
hl(0, "IncSearch", {fg = black, bg = pale_blue})
hl(0, "MatchParen", {fg = pale_blue, bg = black, bold = true})
hl(0, "Cursor", {fg = black, bg = white})
hl(0, "WinSeparator", {fg = dark_grey, bg = black})
hl(0, "Title", {fg = white, bold = true})
hl(0, "Directory", {fg = blue})
hl(0, "NonText", {fg = dark_grey})
hl(0, "SpecialKey", {fg = dark_grey})
hl(0, "Folded", {fg = grey, bg = black})
hl(0, "ColorColumn", {bg = dim_blue})

hl(0, "Comment", {fg = pale_blue, italic = true})
hl(0, "Constant", {fg = blue})
hl(0, "String", {fg = white})
hl(0, "Identifier", {fg = blue})
hl(0, "Function", {fg = dim_blue, bold = true})
hl(0, "PreProc", {fg = blue, bold = true})
hl(0, "Type", {fg = white})
hl(0, "Special", {fg = grey})
hl(0, "Error", {fg = white, bg = blue})
hl(0, "Todo", {fg = black, bg = pale_blue, bold = true})

hl(0, "Pmenu", {fg = grey, bg = black})
hl(0, "PmenuSel", {fg = white, bg = dim_blue})
hl(0, "PmenuSbar", {bg = black})
hl(0, "PmenuThumb", {bg = dark_grey})
hl(0, "WildMenu", {fg = white, bg = dim_blue})

hl(0, "DiagnosticError", {fg = red})
hl(0, "DiagnosticWarn", {fg = grey})
hl(0, "DiagnosticInfo", {fg = pale_blue})
hl(0, "DiagnosticHint", {fg = dark_grey})
hl(0, "DiagnosticUnderlineError", {sp = red, undercurl = true})
hl(0, "DiagnosticUnderlineWarn", {sp = grey, undercurl = true})

hl(0, "DiffAdd", {fg = white, bg = dim_blue})
hl(0, "DiffDelete", {fg = dark_grey, bg = black})
hl(0, "DiffChange", {fg = grey, bg = black})
hl(0, "DiffText", {fg = white, bg = blue})

-- classic vim intro
hl(0, "VimKey", {fg = blue})
local N, K = "Normal", "VimKey"
local intro = {
	{ { "VIM - Vi IMproved", N } },
	{},
	{ { "version 9.2.1352", N } },
	{ { "by Bram Moolenaar et al.", N } },
	{ { "Vim is open source and freely distributable", N } },
	{},
	{ { "Help poor children in Uganda!", N } },
	{ { "type  :help Kuwasha", N }, { "<Enter>", K }, { "    for information ", N } },
	{},
	{ { "type  :q", N }, { "<Enter>", K }, { "               to exit         ", N } },
	{ { "type  :help", N }, { "<Enter>", K }, { "  or  ", N }, { "<F1>", K }, { "  for on-line help", N } },
	{ { "type  :help version9", N }, { "<Enter>", K }, { "   for version info", N } },
}

local ns = vim.api.nvim_create_namespace("vim_intro")
local E = "EndOfBuffer"  -- the tilde

local function show_intro()
	if vim.fn.argc() ~= 0 then return end
	local buf = vim.api.nvim_get_current_buf()
	if vim.api.nvim_buf_get_name(buf) ~= "" then return end
	if vim.api.nvim_buf_line_count(buf) ~= 1 then return end
	if vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] ~= "" then return end

	-- like vim's start screen: no gutter
	local win = vim.api.nvim_get_current_win()
	vim.wo[win].number = false
	vim.wo[win].relativenumber = false

	local cols = vim.o.columns
	local top = math.floor((vim.o.lines - #intro) / 2) - 1
	local vlines = {}
	-- tildes fill the whole left column, text floats over them
	for _ = 1, math.max(top, 0) do vlines[#vlines + 1] = { { "~", E } } end
	for _, line in ipairs(intro) do
		if #line == 0 then
			vlines[#vlines + 1] = { { "~", E } }
		else
			local w = 0
			for _, c in ipairs(line) do w = w + vim.fn.strdisplaywidth(c[1]) end
			local pad = math.max(math.floor((cols - w) / 2), 1)
			local vl = { { "~", E }, { string.rep(" ", pad - 1), N } }
			for _, c in ipairs(line) do vl[#vl + 1] = c end
			vlines[#vlines + 1] = vl
		end
	end

	vim.api.nvim_buf_set_extmark(buf, ns, 0, 0, { virt_lines = vlines })

	local grp = vim.api.nvim_create_augroup("vim_intro_clear", { clear = true })
	local function restore()
		vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
		if vim.api.nvim_win_is_valid(win) then
			vim.wo[win].number = true
			vim.wo[win].relativenumber = true
		end
		pcall(vim.api.nvim_del_augroup_by_id, grp)
	end
	vim.api.nvim_create_autocmd({ "InsertEnter", "TextChanged", "TextChangedI", "BufModifiedSet" }, {
		group = grp, buffer = buf, callback = restore,
	})
	vim.api.nvim_create_autocmd("BufWinEnter", {
		group = grp,
		callback = function()
			if vim.api.nvim_get_current_buf() ~= buf then restore() end
		end,
	})
end

vim.api.nvim_create_autocmd("VimEnter", { callback = show_intro })
