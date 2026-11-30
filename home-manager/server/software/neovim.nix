{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      # 补全引擎
      blink-cmp

      # IDE 核心基础依赖
      plenary-nvim
      nui-nvim
      nvim-web-devicons

      # 四块 IDE 拼图
      neo-tree-nvim   # 左侧文件树
      telescope-nvim  # 全局模糊搜索
      which-key-nvim  # 空格键快捷键提示弹窗
      gitsigns-nvim   # Git 行号边栏标记
      lualine-nvim    # 底部状态栏
      catppuccin-nvim # 配色主题
    ];

    # 专供 Neovim 的 LSP 工具链（Nix + Python + Go）
    extraPackages = with pkgs; [
      nixd
      pyright
      ruff
      gopls
      ripgrep # 供 Telescope 全局搜代码使用
      fd      # 供 Telescope 极速找文件使用
    ];

    initLua = ''
      -- 把空格键设为 Leader 前缀键
      vim.g.mapleader = " "

      -- 基础编辑体验
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 2
      vim.opt.tabstop = 2
      vim.opt.termguicolors = true
      vim.opt.signcolumn = "yes" -- 固定左侧图标列，防止报错/Git 标记闪烁

      -- 1. 主题与状态栏
      vim.cmd.colorscheme("catppuccin-mocha")
      require("lualine").setup({
        options = { theme = "catppuccin" },
      })

      -- 2. Git 侧边栏标记
      require("gitsigns").setup()

      -- 3. 快捷键提示弹窗（按空格停顿即弹出）
      local wk = require("which-key")
      wk.setup()
      wk.add({
        { "<leader>f", group = "查找 (Find)" },
        { "<leader>c", group = "代码 (Code)" },
        { "<leader>r", group = "重构 (Refactor)" },
      })

      -- 4. 左侧文件树 (Neo-tree)
      vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "开关文件树" })

      -- 5. 全局模糊搜索 (Telescope)
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "模糊找文件" })
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "全项目搜代码" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "切换已打开文件" })

      -- 6. 分屏与窗口切换（Ctrl + hjkl 直接在文件树和代码窗口间跳转）
      vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "切到左侧窗口" })
      vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "切到右侧窗口" })
      vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "切到下方窗口" })
      vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "切到上方窗口" })

      -- 7. 自动补全引擎 blink.cmp
      local blink = require("blink.cmp")
      blink.setup({
        keymap = { preset = "enter" },
        completion = {
          documentation = { auto_show = true },
        },
      })

      local capabilities = blink.get_lsp_capabilities()

      -- 8. LSP 配置（Nix / Python / Go）
      vim.lsp.config("nixd", {
        cmd = { "nixd" },
        filetypes = { "nix" },
        root_markers = { "flake.nix", ".git" },
        capabilities = capabilities,
      })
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
      vim.lsp.config("gopls", {
        cmd = { "gopls" },
        filetypes = { "go", "gomod", "gowork", "gotmpl" },
        root_markers = { "go.work", "go.mod", ".git" },
        capabilities = capabilities,
      })
      vim.lsp.enable({ "nixd", "pyright", "ruff", "gopls" })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = ev.buf, desc = "重命名符号" })
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "代码快速修复" })
        end,
      })
    '';
  };
}
