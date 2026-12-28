local cmp = require("blink.cmp")
local unknown_path_types = {
  link = true,
  socket = true,
  fifo = true,
  char = true,
  block = true,
  unknown = true,
}

local function path_icon(ctx)
  local file_type = ctx.item.data.type
  if unknown_path_types[file_type] then
    return require("mini.icons").get("os", "")
  end

  return require("mini.icons").get(file_type, ctx.label)
end

cmp.setup({
  keymap = {
    preset = "enter",
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer", "csharp_namespace" },
    providers = {
      csharp_namespace = {
        module = "csharp-namespace.completion.blink",
        name = "C# Namespace",
      },
    },
  },
  completion = {
    menu = {
      draw = {
        components = {
          kind_icon = {
            text = function(ctx)
              if ctx.source_name ~= "Path" then
                return (require("lspkind").symbol_map[ctx.kind] or "") .. ctx.icon_gap
              end

              local mini_icon = path_icon(ctx)

              return (mini_icon or ctx.kind_icon) .. ctx.icon_gap
            end,

            highlight = function(ctx)
              if ctx.source_name ~= "Path" then
                return ctx.kind_hl
              end

              local mini_icon, mini_hl = path_icon(ctx)
              return mini_icon ~= nil and mini_hl or ctx.kind_hl
            end,
          },
        },
      },
    },
  },
})
