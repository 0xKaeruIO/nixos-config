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

    # 专供 Neovim 使用的外部工具 / LSP（后续再逐步加 Python 和 Go）
    extraPackages = with pkgs; [
      nixd # 现代 Nix 语言服务器，支持 NixOS / Flake / Home Manager 提示
    ];

    extraLuaConfig = ''
      -- 基础编辑体验
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 2
      vim.opt.tabstop = 2
      vim.opt.completeopt = { "menuone", "noselect", "popup" }

      -- 启用 blink.cmp（VS Code 风格：敲字母自动弹窗，方向键选，回车确认）
      local blink = require("blink.cmp")
      blink.setup({
        keymap = { preset = "enter" },
        completion = {
          documentation = { auto_show = true },
        },
      })

      -- Neovim 0.12 原生 LSP 配置：Nix (nixd)
      vim.lsp.config("nixd", {
        cmd = { "nixd" },
        filetypes = { "nix" },
        root_markers = { "flake.nix", ".git" },
      })
      vim.lsp.enable("nixd")

      -- LSP 启动时自动开启内置补全，并绑定常用快捷键
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        end,
      })

      

    '';
  };
}
