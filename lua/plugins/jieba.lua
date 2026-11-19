return {
  "kkew3/jieba.vim",
  -- release 分支尚未包含 register "0 修复，跟 main
  branch = "main",
  vscode = true,
  build = ":call jieba_vim#install()",
  dependencies = "tpope/vim-repeat",
  init = function()
    vim.g.jieba_vim_lazy = 1
    -- 关闭内置键位，下面手动映射；大写 WORD motion 交回 Vim 原生
    vim.g.jieba_vim_keymap = 0
  end,
  config = function()
    local keymap = function(modes, lhs, plug)
      vim.keymap.set(modes, lhs, ("<Plug>(Jieba_%s)"):format(plug), { remap = true })
    end
    for _, k in ipairs({ "w", "b", "e", "ge" }) do
      keymap({ "n", "x", "o" }, k, k)
    end
    for _, k in ipairs({ "iw", "aw" }) do
      keymap({ "x", "o" }, k, k)
    end
    keymap("i", "<C-W>", "C_w")
  end,
}
