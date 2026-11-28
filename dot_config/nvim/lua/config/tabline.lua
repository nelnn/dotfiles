local tabline = require('mini.tabline')
tabline.setup({
  format = function(buf_id, label)
    return tabline.default_format(buf_id, label) .. (vim.bo[buf_id].modified and '+ ' or '')
  end,
})

local function highlight_current()
  vim.api.nvim_set_hl(0, 'MiniTablineCurrent', { fg = '#062329', bg = '#7ad0c6', bold = true })
  vim.api.nvim_set_hl(0, 'MiniTablineModifiedCurrent', { link = 'MiniTablineCurrent' })
end

vim.api.nvim_create_autocmd('ColorScheme', { pattern = 'deepwater', callback = highlight_current })
if vim.g.colors_name == 'deepwater' then highlight_current() end
