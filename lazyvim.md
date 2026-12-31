# Lazyvim

## Installation

```bash
rm -rf ~/.config/nvim
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim
git clone https://github.com/LazyVim/starter ~/.config/nvim
rm -rf ~/.config/nvim/.git
nvim
```

## Lazyvim ColorScheme

```bash
# nvim ~/.config/nvim/lua/plugins/transparency.lua

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cyberdream",
    },
  },

  {
    "scottmckendry/cyberdream.nvim",
    opts = {
      transparent = true,
    },
  },
}
```

## Builtin Plugins Enable

```bash
# nvim ~/.config/nvim/lua/config/lazy.lua

spec = {
    -- add LazyVim and import its plugins
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    { import = "lazyvim.plugins.extras.coding.blink" },
    { import = "lazyvim.plugins.extras.coding.mini-surround" },
    { import = "lazyvim.plugins.extras.coding.yanky" },

    { import = "lazyvim.plugins.extras.dap.core" },

    { import = "lazyvim.plugins.extras.editor.aerial" },
    { import = "lazyvim.plugins.extras.editor.dial" },
    { import = "lazyvim.plugins.extras.editor.inc-rename" },
    { import = "lazyvim.plugins.extras.editor.outline" },
    { import = "lazyvim.plugins.extras.editor.overseer" },
    { import = "lazyvim.plugins.extras.editor.refactoring" },
    { import = "lazyvim.plugins.extras.editor.snacks_explorer" },
    { import = "lazyvim.plugins.extras.editor.snacks_picker" },

    { import = "lazyvim.plugins.extras.formatting.prettier" },
    { import = "lazyvim.plugins.extras.test.core" },

    { import = "lazyvim.plugins.extras.ui.dashboard-nvim" },

    { import = "lazyvim.plugins.extras.util.dot" },
    { import = "lazyvim.plugins.extras.util.gitui" },
    { import = "lazyvim.plugins.extras.util.mini-hipatterns" },

    -- Languages
    { import = "lazyvim.plugins.extras.lang.clangd" },
    { import = "lazyvim.plugins.extras.lang.cmake" },
    { import = "lazyvim.plugins.extras.lang.docker" },
    { import = "lazyvim.plugins.extras.lang.git" },
    { import = "lazyvim.plugins.extras.lang.go" },
    { import = "lazyvim.plugins.extras.lang.json" },
    { import = "lazyvim.plugins.extras.lang.markdown" },
    { import = "lazyvim.plugins.extras.lang.python" },
    { import = "lazyvim.plugins.extras.lang.sql" },
    { import = "lazyvim.plugins.extras.lang.toml" },
    { import = "lazyvim.plugins.extras.lang.yaml" },

    -- import/override with your plugins
    { import = "plugins" },
  },
```

## Install Additional Plugins

```bash
# nvim ~/.config/nvim/lua/plugins/mason.lua

return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, {
        -- C / C++
        "clang-format",
        "clang-tidy",
        "ast-grep",
        "sonarlint-language-server",
        "trivy",

        -- Python
        "debugpy",
        "bandit",
        "mypy",

        -- Go
        "gotests",
        "gotestsum",
        "gomodifytags",
        "iferr",
        "impl",
        "nilaway",
        "semgrep",

        -- Markdown
        "vale",
        "harper-ls",
        "glow",
        "ltex-ls-plus",

        -- JSON
        "jq",
        "biome",
        "fixjson",
      })
    end,
  },
}
```

## Diffview

```bash
# nvim ~/.config/nvim/lua/plugins/diffview.lua

return {
  {
    "sindrets/diffview.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    cmd = {
      "DiffviewOpen",
      "DiffviewFileHistory",
    },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Git Diff View" },
      { "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Close Diff View" },
      { "<leader>gh", "<cmd>DiffviewFileHistory<cr>", desc = "Git File History" },
    },
  },
}
```

## Lazygit Keymap (Ctrl+gg)

```bash
# nvim ~/.config/nvim/lua/config/keymaps.lua

vim.keymap.set("n", "<leader>lg", function()
  Snacks.terminal("lazygit")
end, {
  desc = "Open LazyGit",
  silent = true,
})
```
