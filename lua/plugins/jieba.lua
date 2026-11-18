return {
  "kkew3/jieba.vim",
  vscode = true,
  -- 本地构建：main + 寄存器 "0 修复（未发上游前走本地目录，不再运行时打补丁）
  dir = vim.fn.expand("~/.local/src/jieba.vim"),
  dependencies = "tpope/vim-repeat",
  init = function()
    vim.g.jieba_vim_lazy = 1
    -- 小写 motion / text object 按 jieba 分词；
    -- W/E/B/gE/iW/aW 走本地 punct 分支：只在中文右标点处断开，纯 ASCII 保持 WORD 语义。
    vim.g.jieba_vim_keymap = 0
  end,
  config = function()
    local keymap = function(modes, lhs, plug)
      vim.keymap.set(modes, lhs, ("<Plug>(Jieba_%s)"):format(plug), { remap = true })
    end
    for _, k in ipairs({ "w", "b", "e", "ge", "W", "E", "B", "gE" }) do
      keymap({ "n", "x", "o" }, k, k)
    end
    for _, k in ipairs({ "iw", "aw", "iW", "aW" }) do
      keymap({ "x", "o" }, k, k)
    end
    keymap("i", "<C-W>", "C_w")
  end,
}
