-- my vim config 
vim.opt.termguicolors = true

vim.opt.number = true 
vim.opt.relativenumber = true 
vim.opt.signcolumn = "no"
vim.opt.laststatus = 0
vim.opt.showmode = false

local black = "#000000"
local blue = "#0000ff"
local dim_blue = "#000088"
local white = "#ffffff" 
local grey = "#adadad"
local pale_blue = "#7979fc" 

vim.cmd("highlight clear") 
if vim.fn.exists("syntax_on") then 
	vim.cmd("syntax reset") 
end

local hl = vim.api.nvim_set_hl 

hl(0, "Normal", {fg = white, bg = black})
hl(0, "NormalFloat", {fg = grey, bg = black})
hl(0, "EndOfBuffer", {fg = blue, bg = black}) 
hl(0, "LineNr", {fg = grey, bg = black})
hl(0, "Visual", {fg = pale_blue, bg = black}) 
hl(0, "Search", {fg = black, bg = blue}) 

hl(0, "Comment", {fg = pale_blue, italic = true})
hl(0, "Constant", {fg = blue}) 
hl(0, "String", {fg = white})
hl(0, "Identifier", {fg = blue}) 
hl(0, "Function", {fg = dim_blue, bold = true})
hl(0, "PreProc", {fg = blue, bold = true})
hl(0, "Type", {fg = white})
hl(0, "Special", {fg = grey}) 
hl(0, "Error", {fg = white, bg = blue})
