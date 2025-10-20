local M = {}

function M.apply_wal_colors()
  local json_file = vim.fn.expand("~/.cache/wal/colors.json")
  if not vim.fn.filereadable(json_file) then
    vim.notify("wal colors.json not found.", vim.log.levels.WARN)
    return
  end

  local json = vim.fn.json_decode(vim.fn.readfile(json_file))
  if not json then
    vim.notify("Failed to parse colors.json.", vim.log.levels.ERROR)
    return
  end

  local special = json.special
  local colors = json.colors

  -- Define the highlight groups based on your JSON file
  local normal_bg = special.background
  local normal_fg = special.foreground
  local cursor_color = special.cursor

  local hls = {
    -- Normal and Editor UI colors
    Normal = { fg = normal_fg, bg = normal_bg },
    Cursor = { fg = cursor_color, bg = cursor_color },

    -- Common syntax colors
    Comment = { fg = colors.color8, italic = true },  -- <--- FIXED: change 'style' to 'italic'
    String = { fg = colors.color10 },
    Number = { fg = colors.color11 },
    Boolean = { fg = colors.color12 },
    Keyword = { fg = colors.color13 },
    Function = { fg = colors.color6 },
    Type = { fg = colors.color4 },
    Statement = { fg = colors.color5 },
  }

  -- Apply the highlight groups using Neovim's API
  for group, opts in pairs(hls) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- This sets the background for the window border
  vim.api.nvim_set_hl(0, "WinSeparator", { fg = colors.color8, bg = "NONE" })

  -- This sets the background of the status line
  vim.api.nvim_set_hl(0, "StatusLine", { fg = colors.color8, bg = colors.color0 })
end

return M
