vim.pack.add({
	{ src = "https://github.com/okuuva/auto-save.nvim", name = "autosave" },
	{ src = "https://github.com/vladdoster/remember.nvim", name = "remember" },
	{ src = "https://github.com/Aasim-A/scrollEOF.nvim", name = "scrolleof" },
	{ src = "https://github.com/folke/flash.nvim", name = "flash" },
})

require("auto-save").setup({
	enabled = true,
	trigger_events = {
		immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
		defer_save = { "InsertLeave" }, -- save after debounce
		cancel_deferred_save = { "InsertEnter" }, -- cancel pending save
	},
	debounce_delay = 1000,
	noautocmd = true,
})

-- enable remember
require("remember").setup({})

-- enable scrolleof
require("scrollEOF").setup({
	-- The pattern used for the internal autocmd to determine
	-- where to run scrollEOF. See https://neovim.io/doc/user/autocmd.html#autocmd-pattern
	pattern = "*",
	-- Whether or not scrollEOF should be enabled in insert mode
	insert_mode = false,
	-- Whether or not scrollEOF should be enabled in floating windows
	floating = true,
	-- List of filetypes to disable scrollEOF for.
	disabled_filetypes = { "terminal" },
	-- List of modes to disable scrollEOF for. see https://neovim.io/doc/user/builtin.html#mode()
	disabled_modes = { "t", "nt" },
})

do
  local au = vim.api.nvim_get_autocmds({ group = "ScrollEOF", event = "WinResized" })[1]
  if au and au.callback then
    vim.api.nvim_del_autocmd(au.id)
    vim.api.nvim_create_autocmd({ "WinResized", "WinEnter" }, {
      group = "ScrollEOF",
      pattern = "*",
      callback = function(ev)
        local ok, err = pcall(au.callback, ev)
        if not ok and not tostring(err):find("Invalid window id") then
          error(err)
        end
      end,
    })
  end
end
