require('reviewer-nvim').setup({
  enabled              = true,
  picker               = "telescope",
  default_split        = "vsplit",    -- "edit" | "split" | "vsplit" | "tab"
  checkout_on_load     = true,     -- git checkout source branch when a review is loaded
  auto_show_discussion = true, -- open discussion popup when jumping to a discussion line
  highlights           = {
    addition = { bg = "#1a3a1a" },   -- custom green
    deletion = { bg = "#3a1a1a" },   -- custom red
    changed  = { link = "CurSearch" } -- reuse another group
  },
  indicators           = {
    discussion_hl    = { fg = "#ffaa00", bold = true },
    deletion_sign_hl = { link = "DiffDelete" }
  },
    keymaps = {
    -- moving around
    next            = "]r",          -- next change in this file
    prev            = "[r",          -- previous change in this file
    next_file       = "]R",          -- next file in the review
    prev_file       = "[R",
    next_unviewed   = "]u",          -- next file not viewed yet
    next_discussion = "]n",
    prev_discussion = "[n",

    -- the review loop
    comment         = "<leader>rc",  -- open thread at cursor (or start one), start typing (<C-s> to send)
    toggle_viewed   = "<leader>rv",  -- mark file viewed/unviewed

    -- pickers
    select          = "<leader>rs",  -- select review
    files           = "<leader>rf",
    changes         = "<leader>rh",  -- hunks
    discussions     = "<leader>rd",

    -- context
    description     = "<leader>ro",  -- overview
    base_file       = "<leader>rb",  -- file as it was before the review
    base_file_vsplit = "<leader>rB", -- same, in a vertical split

    -- finishing
    submit          = "<leader>rx",  -- send "> " lines (also <C-s> inside reply buffers)
    approve         = "<leader>ra",
    close           = "<leader>rq",  -- end the review, back to your branch
  },
})

require("lualine").setup({
  sections = {
    lualine_x = {
      function() return require("reviewer-nvim").statusline() end,
      "encoding", "fileformat", "filetype", -- keep whatever you already have
    },
  },
})
