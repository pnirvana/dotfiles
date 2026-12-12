-- Java, Groovy, Spock, Maven and Spring: https://github.com/pnirvana/nvim-cafebabe
-- Removing this file brings back the plugins switched off below.
return {
  {
    "pnirvana/nvim-cafebabe",
    ft = { "java", "groovy", "xml", "yaml", "jproperties" },
    cmd = "Cafebabe",
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function(ev)
          vim.bo[ev.buf].shiftwidth = 4
          vim.bo[ev.buf].tabstop = 4
          vim.bo[ev.buf].softtabstop = 4
          vim.bo[ev.buf].expandtab = true
        end,
      })
    end,
    opts = {
      format = {
        profile = vim.fn.stdpath("config") .. "/code-styles/eclipse-java-formatter.xml",
        profile_name = "Default",
        groovy = { indent_labels = true, indent_size = 4 },
      },
    },
  },
  -- These work on the same files and would show everything twice.
  { "nvim-java/nvim-java", enabled = false },
  { "neotest-spock", enabled = false },
  { "nvim-neotest/neotest", enabled = false }, -- Spock was its only adapter
}
