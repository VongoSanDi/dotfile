local snippets = require('mini.snippets')

local lang_patterns = {
  -- Recognize special injected language of markdown tree-sitter parser
  markdown_inline = { 'markdown.json' },
}

snippets.setup({
  snippets = {
    snippets.gen_loader.from_lang({ lang_patterns = lang_patterns }),
  },
})

-- Show snippets in the mini.completion menu
MiniSnippets.start_lsp_server()
