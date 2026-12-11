-- Neovim config for vscode-neovim (model: vscode-neovim-pack)
-- Inside VSCode: mappings in Lua calling vscode.action(); outside: raw nvim.
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- === Standalone nvim: essential raw options, nothing else ===
if not vim.g.vscode then
	local opt = vim.opt
	opt.number = true
	opt.termguicolors = true
	opt.signcolumn = "yes"
	opt.cursorline = true
	opt.scrolloff = 8
	opt.tabstop = 2
	opt.shiftwidth = 2
	opt.expandtab = true
	opt.ignorecase = true
	opt.smartcase = true
	opt.splitbelow = true
	opt.splitright = true
	opt.clipboard = "unnamedplus"
	opt.undofile = true
	opt.grepprg = "rg --vimgrep"
	map("v", "J", ":m '>+1<CR>gv=gv", opts)
	map("v", "K", ":m '<-2<CR>gv=gv", opts)
	map("n", "<Esc>", "<cmd>noh<CR>", opts)
	return
end

-- === vscode-neovim: wrapper for VSCode actions ===
-- vscode-neovim >= 0.9 exposes a Lua module: require('vscode').call(cmd).
-- Older versions register the RPC function "vscode.action" instead.
local ok, vscode = pcall(require, "vscode")
local function action(cmd)
	if ok and vscode and vscode.call then
		return function() vscode.call(cmd) end
	end
	return function() vim.call("vscode.action", cmd) end -- legacy fallback
end

-- Basic editing
map("n", "<Esc>", "<cmd>noh<CR>", opts)
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Files / explorer
map("n", "<leader>e", action("workbench.view.explorer"), { desc = "Explorer" })
map("n", "<leader>f", action("workbench.action.quickOpen"), { desc = "Quick Open" })
map("n", "<leader>sf", action("workbench.action.findInFiles"), { desc = "Global search" })

-- Terminal
map("n", "<leader>;", action("workbench.action.terminal.toggleTerminal"), { desc = "Terminal" })

-- Code navigation (LSP via VSCode)
map("n", "gd", action("editor.action.revealDefinition"), { desc = "Go to definition" })
map("n", "gr", action("editor.action.goToReferences"), { desc = "References" })
map("n", "gy", action("editor.action.goToTypeDefinition"), { desc = "Type definition" })
map("n", "K", action("editor.action.showHover"), { desc = "Hover" })
map("n", "<leader>rn", action("editor.action.rename"), { desc = "Rename" })
map("n", "<leader>ca", action("editor.action.quickFix"), { desc = "Code action" })

-- Symbols / problems / quickfix
map("n", "<leader>o", action("workbench.action.gotoSymbol"), { desc = "Symbols in file" })
map("n", "<leader>d", action("workbench.actions.view.toggleProblems"), { desc = "Problems" })
map("n", "]d", action("editor.action.marker.next"), { desc = "Next problem" })
map("n", "[d", action("editor.action.marker.prev"), { desc = "Previous problem" })

-- Panel/workbench navigation handled by keybindings.json (ctrl+h/j/k/l).

-- Palette
map("n", "<leader>p", action("workbench.action.showCommands"), { desc = "Command palette" })
