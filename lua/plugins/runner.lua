return {
  "CRAG666/code_runner.nvim",
  config = true,
  keys = {
    { "<leader>rr", "<cmd>RunCode<cr>", desc = "Run Code" },
    { "<leader>rf", "<cmd>RunFile<cr>", desc = "Run File" },
  },
  opts = {
    mode = "term",
    focus = true,
    filetype = {
      python = "python3 -u",
      cpp = {
        "cd $dir &&",
        "g++ -std=c++17 -Wall -Wextra $fileName -o /tmp/$fileNameWithoutExt &&",
        "/tmp/$fileNameWithoutExt",
      },
    },
  },
}
