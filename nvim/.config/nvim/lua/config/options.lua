local opt = vim.opt

-- Quebra visualmente linhas longas
opt.wrap = true

-- Quebra apenas em espaços, quando possível
opt.linebreak = true

-- Não insere quebras reais no arquivo
opt.textwidth = 0

-- (Opcional) mostra uma régua na coluna 120
opt.colorcolumn = "120"

-- Mantém a indentação visual das linhas quebradas
opt.breakindent = true

-- Mostra um símbolo indicando que a linha continua
opt.showbreak = "↪ "
