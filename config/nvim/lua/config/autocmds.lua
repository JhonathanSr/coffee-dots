-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- :JqFormat [filter]
-- Reformats the current buffer with jq. Equivalent to `:%!jq .`, but it
-- validates first (a failing filter would leave the buffer empty) and then
-- restores the json filetype, because `:%!` only replaces bytes: it does not
-- re-run filetype detection, so a buffer opened as `bigfile` would otherwise
-- stay without syntax/indentexpr.
vim.api.nvim_create_user_command("JqFormat", function(args)
  if vim.fn.executable("jq") == 0 then
    vim.notify("JqFormat: jq not found in PATH", vim.log.levels.ERROR)
    return
  end

  local buf = vim.api.nvim_get_current_buf()
  local filter = args.args ~= "" and args.args or "."
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

  local ok, out = pcall(vim.fn.systemlist, { "jq", filter }, lines)
  if not ok or vim.v.shell_error ~= 0 then
    vim.notify(
      "JqFormat: invalid JSON, buffer left untouched\n" .. table.concat(out or {}, "\n"),
      vim.log.levels.ERROR
    )
    return
  end

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, out)
  vim.bo[buf].filetype = "json"
  vim.notify(("JqFormat: %d lines"):format(#out), vim.log.levels.INFO)
end, { nargs = "?", desc = "Reformat buffer as JSON with jq and restore json filetype" })
