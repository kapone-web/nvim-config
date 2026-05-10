vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
-- 1. Search expression, highlight matches, jump to first match
vim.keymap.set("n", "<leader>sf", function()
  local find = vim.fn.input("Find: ")

  if find == "" then
    return
  end

  local escaped_find = vim.fn.escape(find, "/\\")
  local pattern = "\\V" .. escaped_find

  vim.opt.hlsearch = true
  vim.fn.setreg("/", pattern)

  vim.cmd("normal! gg")
  local found = vim.fn.search(pattern, "W")

  if found == 0 then
    print("No match found: " .. find)
    return
  end

  vim.cmd("normal! zz")
end, {
  desc = "Search and highlight expression",
})

-- 2. Replace the current searched expression in the whole file
vim.keymap.set("n", "<leader>sr", function()
  local search_pattern = vim.fn.getreg("/")

  if search_pattern == "" then
    print("No active search pattern")
    return
  end

  local replace = vim.fn.input("Replace with: ")
  local escaped_replace = vim.fn.escape(replace, "/\\&")

  vim.cmd("%s/" .. search_pattern .. "/" .. escaped_replace .. "/gc")
end, {
  desc = "Replace current search in file",
})
