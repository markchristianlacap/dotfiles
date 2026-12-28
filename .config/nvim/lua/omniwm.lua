local M = {}

local palettes = {
  light = {
    base00 = "#ffffff",
    base01 = "#ffffff",
    base02 = "#f6f6f6",
    base03 = "#000000",
    base04 = "#000000",
    base05 = "#000000",
    base06 = "#000000",
    base07 = "#000000",
    base08 = "#ea0005",
    base09 = "#bd3903",
    base0A = "#8f7200",
    base0B = "#23863c",
    base0C = "#00819b",
    base0D = "#0075db",
    base0E = "#c521db",
    base0F = "#c10004",
    bg = "#ffffff",
    surface = "#ffffff",
    text = "#000000",
    accent = "#007aff",
    secondary = "#547599",
    tertiary = "#8500ff",
    error = "#ff383c",
    red = "#ea0005",
    green = "#23863c",
    yellow = "#8f7200",
    blue = "#0075db",
    magenta = "#c521db",
    cyan = "#00819b",
  },
  dark = {
    base00 = "#1e1e1e",
    base01 = "#1e1e1e",
    base02 = "#282828",
    base03 = "#ffffff",
    base04 = "#ffffff",
    base05 = "#ffffff",
    base06 = "#ffffff",
    base07 = "#ffffff",
    base08 = "#ff4245",
    base09 = "#ff8c23",
    base0A = "#ffd600",
    base0B = "#30d158",
    base0C = "#3cd3fe",
    base0D = "#0091ff",
    base0E = "#db34f2",
    base0F = "#ff6b6d",
    bg = "#1e1e1e",
    surface = "#1e1e1e",
    text = "#ffffff",
    accent = "#007aff",
    secondary = "#8cc3ff",
    tertiary = "#b666ff",
    error = "#ff4245",
    red = "#ff4245",
    green = "#30d158",
    yellow = "#ffd600",
    blue = "#0091ff",
    magenta = "#db34f2",
    cyan = "#3cd3fe",
  },
}

local state = _G.omniwm_state or {}
_G.omniwm_state = state

local see_through = {
  "Normal", "NormalNC", "SignColumn", "EndOfBuffer", "LineNr", "FoldColumn",
  "CursorLineNr", "CursorLineSign", "CursorLineFold",
}

local function picker_highlights(c)
  return {
    TelescopeNormal = { link = "NormalFloat" },
    TelescopeBorder = { link = "FloatBorder" },
    TelescopeTitle = { fg = c.bg, bg = c.base0D, bold = true },
    TelescopePromptPrefix = { fg = c.base0D },
    TelescopeSelection = { link = "CursorLine" },
    TelescopeMatching = { fg = c.base0A, bold = true },
    MiniPickNormal = { link = "NormalFloat" },
    MiniPickBorder = { link = "FloatBorder" },
    MiniPickBorderText = { fg = c.base0D, bold = true },
    MiniPickPrompt = { fg = c.base05 },
    MiniPickMatchCurrent = { link = "CursorLine" },
    MiniPickMatchRanges = { fg = c.base0A, bold = true },
  }
end

local function apply(opts)
  local background = vim.o.background
  local colors = palettes[background] or palettes.dark
  state.active = true
  state.background = background

  local scheme = {}
  for name, value in pairs(colors) do
    if name:match("^base0%x$") then
      scheme[name] = value
    end
  end
  local announced = false
  local watch = vim.api.nvim_create_autocmd("ColorScheme", {
    once = true,
    callback = function()
      announced = true
    end,
  })
  require("base16-colorscheme").setup(scheme)
  pcall(vim.api.nvim_del_autocmd, watch)
  if vim.o.background ~= background then
    vim.o.background = background
  end

  for group, spec in pairs(picker_highlights(colors)) do
    vim.api.nvim_set_hl(0, group, spec)
  end
  if opts.transparent then
    for _, group in ipairs(see_through) do
      local spec = vim.api.nvim_get_hl(0, { name = group, link = false })
      spec.bg, spec.ctermbg = nil, nil
      vim.api.nvim_set_hl(0, group, spec)
    end
  end

  vim.g.colors_name = "omniwm"
  if not announced then
    vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "omniwm", modeline = false })
  end
  vim.api.nvim_exec_autocmds("User", { pattern = "OmniWMColors", modeline = false, data = vim.deepcopy(colors) })
end

function M.setup(opts)
  if state.busy then
    return
  end
  if opts ~= nil then
    state.opts = opts
  end
  state.busy = true
  local ok, problem = pcall(apply, state.opts or {})
  state.busy = false
  if not ok then
    error(problem, 0)
  end
end

local function reapply()
  if not state.active then
    return
  end
  local current = vim.g.colors_name
  if current ~= nil and current ~= "omniwm" then
    return
  end
  package.loaded["omniwm"] = nil
  local ok, omniwm = pcall(require, "omniwm")
  if ok then
    pcall(omniwm.setup)
  end
end

local events = vim.api.nvim_create_augroup("OmniWM", { clear = true })
vim.api.nvim_create_autocmd("Signal", { group = events, pattern = "SIGUSR1", callback = reapply })
vim.api.nvim_create_autocmd("OptionSet", {
  group = events,
  pattern = "background",
  callback = function()
    if state.background ~= vim.o.background then
      reapply()
    end
  end,
})

return M
