return  {
  "ThePrimeagen/harpoon",
  branch = "harpoon2", -- if you're using the new version!
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("harpoon"):setup()
  end,
  }
