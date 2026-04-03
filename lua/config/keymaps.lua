local mapKey = require("utils.keyMapper").mapKey

-- Neotree toggle
mapKey('<leader>e', ':Neotree toggle<cr>')

-- pane navigation
mapKey('<C-h>', '<C-w>h') -- Left
mapKey('<C-j>', '<C-w>j') -- Down
mapKey('<C-k>', '<C-w>k') -- Up
mapKey('<C-l>', '<C-w>l') -- Right

-- buffer tabs
mapKey('<S-h>', ':BufferLineCyclePrev<CR>')
mapKey('<S-l>', ':BufferLineCycleNext<CR>')
mapKey('<leader>bd', ':bdelete<CR>')

-- Search Highlight
mapKey('<leader>h', ':nohlsearch<CR>')

-- indent
mapKey('<', '<gv', 'v')
mapKey('>', '>gv', 'v')
