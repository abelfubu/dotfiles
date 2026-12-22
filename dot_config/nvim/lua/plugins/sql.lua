return {
  {
    "2giosangmitom/sqmeow.nvim",
    version = "*",
    dependencies = { "MunifTanjim/nui.nvim" },
    build = function()
      require("sqmeow").install()
    end,
    opts = {},
    keys = {
      {
        "<leader>mm",
        "<CMD>Sqmeow<CR>",
        desc = "Find database objects",
      },
      {
        "<leader>mf",
        function()
          require("sqmeow.pickers.snacks").find()
        end,
        desc = "Find database objects",
      },
    },
    cmd = "Sqmeow",
  },
}
