return {
  {
    "elanmed/fzf-lua-frecency.nvim",
    dependencies = { "ibhagwan/fzf-lua" },
    -- Start recording visits before the first BufEnter, not only after opening the picker.
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
      {
        "<leader>fr",
        function()
          require("fzf-lua-frecency").frecency({ cwd_only = true })
        end,
        desc = "Frecent project files",
      },
      {
        "<leader>fR",
        function()
          require("fzf-lua-frecency").frecency()
        end,
        desc = "Frecent files (all projects)",
      },
    },
  },
}
