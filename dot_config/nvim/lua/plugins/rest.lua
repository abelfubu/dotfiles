return {
  {
    "dont-be-evil-company/kulala.nvim",
    enabled = true,
    version = "5.3.4",
    submodules = false,
    ft = { "http", "rest" },
    config = function(_, opts)
      require("kulala").setup(opts)

      -- Register after setup adds Kulala's queries to the runtime path.
      local group =
        vim.api.nvim_create_augroup("kulala_highlight", { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        pattern = { "http", "rest" },
        callback = function(ev)
          vim.treesitter.start(ev.buf, "kulala_http")
        end,
      })
    end,
    opts = {
      global_keymaps = true,
      global_keymaps_prefix = "<leader>r",
      kulala_keymaps_prefix = "",
      ui = {
        display_mode = "float",
        win_opts = {
          wo = { foldmethod = "None" },
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "http", "graphql" },
    },
  },
}
