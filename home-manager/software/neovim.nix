{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      blink-cmp
    ];

    # 专供 Neovim 的 LSP 工具链（Nix + Python + Go）
    extraPackages = with pkgs; [
      nixd
      pyright
      ruff
      gopls
    ];

    extraLuaConfig = ''
      -- 把空格键设为 Leader 前缀键
      vim.g.mapleader = " "

      -- 基础编辑体验
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 2
      vim.opt.tabstop = 2

      -- 自动补全引擎 blink.cmp
      local blink = require("blink.cmp")
      blink.setup({
        keymap = { preset = "enter" },
        completion = {
          documentation = { auto_show = true },
        },
      })

      local capabilities = blink.get_lsp_capabilities()

      -- 1. Nix LSP
      vim.lsp.config("nixd", {
        cmd = { "nixd" },
        filetypes = { "nix" },
        root_markers = { "flake.nix", ".git" },
        capabilities = capabilities,
      })

      -- 2. Python LSP（类型检查 + 补全）& Ruff（Lint）
      vim.lsp.config("pyright", {
        cmd = { "pyright-langserver", "--stdio" },
        filetypes = { "python" },
        root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
        capabilities = capabilities,
      })
      vim.lsp.config("ruff", {
        cmd = { "ruff", "server" },
        filetypes = { "python" },
        root_markers = { "pyproject.toml", "ruff.toml", ".git" },
        capabilities = capabilities,
      })

      -- 3. Go LSP（官方 gopls）
      vim.lsp.config("gopls", {
        cmd = { "gopls" },
        filetypes = { "go", "gomod", "gowork", "gotmpl" },
        root_markers = { "go.work", "go.mod", ".git" },
        capabilities = capabilities,
      })

      -- 统一启用所有配置好的 LSP
      vim.lsp.enable({ "nixd", "pyright", "ruff", "gopls" })

      -- LSP 挂载后绑定常用 IDE 快捷键
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        end,
      })
    '';
  };
}
