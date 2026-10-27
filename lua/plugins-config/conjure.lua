-- Conjure is configured via vim.g globals, not a setup() call.
-- maplocalleader is set to ',' in init.lua, so all <localleader> bindings use that.

-- Use the stdio Python client for .py files
vim.g["conjure#filetype#python"] = "conjure.client.python.stdio"

-- Command used to start the Python REPL (swap for 'uv run python' if needed)
-- -i = force interactive mode so expression results are printed (not just explicit print())
-- -q = suppress the version/copyright banner
vim.g["conjure#client#python#stdio#command"] = "python3 -iq"

-- HUD (floating log window that shows eval results)
vim.g["conjure#log#hud#enabled"] = true
vim.g["conjure#log#hud#width"] = 0.42
vim.g["conjure#log#hud#height"] = 0.3
-- Hide the HUD after this many seconds of inactivity (0 = never)
vim.g["conjure#log#hud#passive_close_delay"] = 2000

-- Re-eval the whole buffer into the REPL every time you save
vim.g["conjure#client#python#stdio#eval_on_save"] = true

-- Keep the log buffer but don't focus it on eval
vim.g["conjure#log#jump_to_latest#enabled"] = false
