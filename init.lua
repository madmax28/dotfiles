if vim.g.dotfiles_rtp == nil then
    error("dotfiles_rtp unset")
end

vim.opt.rtp:append(vim.g.dotfiles_rtp)
require 'config'
