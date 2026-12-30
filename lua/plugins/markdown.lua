
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "norg", "rmd", "org" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      enabled = true,
      render_modes = { "n", "c", "t" },

      heading = {
        enabled = true,
        sign = true,
        icons = {
          "󰼏 ",
          "󰎨 ",
          "󰼑 ",
          "󰎲 ",
          "󰼓 ",
          "󰎴 ",
        },
        width = "full",
      },

      code = {
        enabled = true,
        sign = true,
        style = "full",
        border = "thin",
        language = true,
        position = "left",
      },

      bullet = {
        enabled = true,
        icons = { "●", "○", "◆", "◇" },
      },

      checkbox = {
        enabled = true,
        unchecked = {
          icon = "󰄱 ",
          highlight = "RenderMarkdownUnchecked",
        },
        checked = {
          icon = "󰱒 ",
          highlight = "RenderMarkdownChecked",
        },
      },

      quote = {
        enabled = true,
        icon = "▋",
      },

      pipe_table = {
        enabled = true,
        style = "full",
      },

      link = {
        enabled = true,
        image = "󰥶 ",
        hyperlink = "󰌹 ",
      },
    },
  },
}

