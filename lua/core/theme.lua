-- nvim と WezTerm で共有するテーマの切り替え
-- 状態ファイルにテーマ ID を1行で書く。WezTerm も同じファイルを読む（~/.config/wezterm/wezterm.lua）
local M = {}

M.state_dir = vim.fn.expand("~/.local/state/theme")
M.state_file = M.state_dir .. "/current"
M.default = "gruvbox"

-- ID は WezTerm 側・シェルの theme コマンドと揃える
M.themes = {
  { id = "gruvbox",         colorscheme = "gruvbox" },
  { id = "kanagawa-wave",   colorscheme = "kanagawa-wave" },
  { id = "kanagawa-dragon", colorscheme = "kanagawa-dragon" },
  { id = "catppuccin",      colorscheme = "catppuccin-mocha" },
  { id = "tokyonight",      colorscheme = "tokyonight-night" },
  { id = "rose-pine",       colorscheme = "rose-pine-main" },
  { id = "everforest",      colorscheme = "everforest" },
  { id = "nightfox",        colorscheme = "nightfox" },
}

local function find(id)
  for _, t in ipairs(M.themes) do
    if t.id == id then return t end
  end
end

local function ids()
  return vim.tbl_map(function(t) return t.id end, M.themes)
end

function M.read()
  local f = io.open(M.state_file, "r")
  if not f then return M.default end
  local id = vim.trim(f:read("*l") or "")
  f:close()
  return find(id) and id or M.default
end

local function write(id)
  vim.fn.mkdir(M.state_dir, "p")
  local f = assert(io.open(M.state_file, "w"))
  f:write(id .. "\n")
  f:close()
end

-- WezTerm の背景の半透明を活かすため、背景色を持つグループを透明にする
local transparent_groups = {
  "Normal", "NormalNC", "SignColumn", "LineNr", "EndOfBuffer", "FoldColumn",
  "NvimTreeNormal", "NvimTreeNormalNC", "NvimTreeEndOfBuffer",
}
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("theme_transparent", { clear = true }),
  callback = function()
    for _, g in ipairs(transparent_groups) do
      local hl = vim.api.nvim_get_hl(0, { name = g, link = false })
      hl.bg = nil
      hl.ctermbg = nil
      vim.api.nvim_set_hl(0, g, hl)
    end
  end,
})

M.current = nil

function M.apply(id)
  local t = find(id)
  if not t then
    vim.notify("テーマが見つかりません: " .. tostring(id), vim.log.levels.ERROR)
    return
  end
  if M.current == id then return end
  vim.o.background = "dark"
  local ok, err = pcall(vim.cmd.colorscheme, t.colorscheme)
  if not ok then
    vim.notify("テーマを読み込めませんでした: " .. err, vim.log.levels.ERROR)
    return
  end
  M.current = id
end

-- 切り替えて状態ファイルに保存する。WezTerm と他の nvim もこのファイルの変更を見て追従する
function M.set(id)
  if id == "random" then
    local others = vim.tbl_filter(function(x) return x ~= M.current end, ids())
    math.randomseed(vim.uv.hrtime())
    id = others[math.random(#others)]
  end
  M.apply(id)
  if M.current == id then
    write(id)
    vim.notify("テーマ: " .. id)
  end
end

function M.pick()
  local items = ids()
  vim.ui.select(items, {
    prompt = "テーマ（今: " .. tostring(M.current) .. "）",
  }, function(choice)
    if choice then M.set(choice) end
  end)
end

-- 別の nvim やシェルの theme コマンドで状態ファイルが変わったら追従する
local function watch()
  vim.fn.mkdir(M.state_dir, "p")
  local handle = vim.uv.new_fs_event()
  if not handle then return end
  handle:start(M.state_dir, {}, vim.schedule_wrap(function()
    M.apply(M.read())
  end))
end

function M.setup()
  M.apply(M.read())
  watch()

  vim.api.nvim_create_user_command("Theme", function(opts)
    if opts.args == "" then M.pick() else M.set(opts.args) end
  end, {
    nargs = "?",
    complete = function() return vim.list_extend(ids(), { "random" }) end,
    desc = "テーマを切り替える（WezTerm も追従）",
  })
  vim.keymap.set("n", "<leader>ut", M.pick, { desc = "テーマを選ぶ" })
  vim.keymap.set("n", "<leader>uT", function() M.set("random") end, { desc = "テーマをランダムに変える" })
end

return M
