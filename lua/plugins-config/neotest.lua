require("neotest").setup({
  adapters = {
    require("neotest-golang")({runner = "gotestsum"}),
  },
  output = {
    enabled = true,
    open_on_run = "short",
  },
  output_panel = {
    enabled = true,
    open = "botright vsplit | vertical resize 90",
  },
})
