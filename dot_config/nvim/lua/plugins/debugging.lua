return {
  {
    "nelnn/bear.nvim",
    branch = "feat/add-pypsark-support",
    ft = "python",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    opts = {
      cache_dir = "~/.cache/nvim/bear",
      file_name = "tmp_" .. os.date("%m%d_%H%M%S") .. ".csv",
      remove_file = false,
      window = {
        width = 0.9,
        height = 0.8,
        border = "rounded"
      },
      keymap = {
        visualise = "<Leader>df",
        visualise_buf = "<leader>bdf",
      }
    },
    config = function(_, opts)
      local df_visidata = require("bear")
      df_visidata.setup(opts)
    end,
  },

  {
    "mfussenegger/nvim-dap",
    ft = "python",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "mfussenegger/nvim-dap-python",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local path = "~/.local/share/nvim/mason/packages/debugpy/venv/bin/python"
      local dap, dapui = require("dap"), require("dapui")
      require("dap-python").setup(path)
      dapui.setup({
        layouts = {
          {
            elements = {
              { id = "watches",     size = 0.20 },
              { id = "scopes",      size = 0.40 },
              { id = "breakpoints", size = 0.20 },
              { id = "stacks",      size = 0.20 },
            },
            size = 30,
            position = "left",
          },
          {
            elements = {
              -- { id = "console", size = 0.25 },
              { id = "repl", size = 1 },
            },
            size = 10,
            position = "bottom",
          },
        },
      })

      -- Python Debugging configuration. Set cwd as root directory.
      -- !Important: PYTHONPATH starts with "/Users/..."
      local function create_python_config(name, project_path)
        local cwd = vim.fn.getcwd() .. project_path
        return {
          type = "python",
          request = "launch",
          name = name,
          program = "${file}",
          cwd = function()
            print(cwd)
            return cwd
          end,
          env = {
            PYTHONPATH = cwd .. ":${env:PYTHONPATH}"
          }
        }
      end

      table.insert(dap.configurations.python, create_python_config("Autostock", "/projects/autostock"))
      table.insert(dap.configurations.python, create_python_config("Client Reports", "/projects/client-reports"))
      table.insert(dap.configurations.python, create_python_config("Perfect Workforce", "/projects/perfect_workforce"))
      table.insert(dap.configurations.python, create_python_config("Sentinel", "/projects/sentinel"))
      table.insert(dap.configurations.python, create_python_config("Huboo Utils", "/lib/huboo-utils"))
      local root_config = create_python_config("Root", "")
      table.insert(dap.configurations.python, root_config)

      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.toggle()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.toggle()
      end

      vim.keymap.set("n", "<Leader>dd", dap.run, { desc = "DAP run" })
      vim.keymap.set("n", "<Leader>dr", dap.restart, { desc = "DAP restart" })
      vim.keymap.set("n", "<Leader>dt", dap.terminate, { desc = "DAP terminate" })
      vim.keymap.set("n", "<Leader>db", dap.toggle_breakpoint, { desc = "DAP toggle breakpoint" })
      vim.keymap.set("n", "<Leader>dc", function()
        dap.run(root_config)
      end, { desc = "DAP run Python (Root)" })
      vim.keymap.set("n", "<Leader>dC", dap.continue, { desc = "DAP continue / choose configuration" })
      vim.keymap.set("n", "<Leader>di", dap.step_into, { desc = "DAP step into" })
      vim.keymap.set("n", "<Leader>dn", dap.step_over, { desc = "DAP step over" })
      vim.keymap.set("n", "<Leader>do", dap.step_out, { desc = "DAP step out" })
      vim.keymap.set("n", "<Leader>dw", dapui.toggle, { desc = "DAP toggle UI" })
    end,
  },
}
