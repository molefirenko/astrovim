return {
  "mfussenegger/nvim-dap",
  config = function()
    -- AstroNvim's default config (vscode launch.json parser) is a function: it must be called
    require "astronvim.plugins.configs.nvim-dap"()
    local dap = require "dap"
    dap.adapters.php = {
      type = "executable",
      -- Mason's launcher shim, independent of the package's internal file layout
      command = vim.fn.stdpath "data" .. "/mason/bin/php-debug-adapter",
    }
    dap.configurations.php = {
      {
        type = "php",
        request = "launch",
        name = "Listen for XDebug",
        port = 9003,
        -- resolved by nvim-dap when each session starts, so it follows `:cd` changes
        pathMappings = {
          ["/var/www/html/"] = "${workspaceFolder}/",
        },
      },
    }
  end,
}
