return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main", -- master is frozen and incompatible with Neovim 0.12+
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local parsers = {
      "lua", "python", "bash", "yaml", "toml", "xml", "html",
      "php", "java", "markdown", "markdown_inline",
      "vim", "vimdoc", "query", "c",
    }
    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        -- Enable treesitter highlighting when a parser exists for this filetype
        if pcall(vim.treesitter.start, ev.buf) then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}

