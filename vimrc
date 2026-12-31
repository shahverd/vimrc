" ===== Plugins =====
for repo in [
      \ 'yegappan/lsp',
      \ 'tpope/vim-surround',
      \ 'tpope/vim-fugitive',
      \ 'ghifarit53/tokyonight-vim',
      \ 'junegunn/fzf',
      \ 'junegunn/fzf.vim',
      \ 'sebdah/vim-delve',
      \ 'jiangmiao/auto-pairs',
      \ ]
  let dir = $HOME . '/.vim/pack/plugins/start/' . fnamemodify(repo, ':t')
  if !isdirectory(dir)
    echomsg 'Installing ' . repo . ' ...'
    redraw
    call system('git clone -q --depth 1 https://github.com/' . repo . ' ' . shellescape(dir))
    echomsg (v:shell_error ? 'Failed: ' : 'Installed: ') . repo
  endif
endfor

filetype plugin indent on
syntax enable

" ===== General =====
set encoding=utf-8
set number relativenumber
set showcmd wildmenu wildmode=longest:full,full
set hidden
set mouse=a
set completeopt=menuone,noinsert,noselect

set expandtab tabstop=4 shiftwidth=4 softtabstop=4 autoindent
set ignorecase smartcase incsearch hlsearch

call mkdir(expand('~/.vim/undo'), 'p')
call mkdir(expand('~/.vim/swap'), 'p')
set undofile undodir=~/.vim/undo//
set directory=~/.vim/swap//

" ===== Appearance =====
set termguicolors background=dark
let g:tokyonight_style = 'night'
let g:tokyonight_enable_italic = 1
silent! colorscheme tokyonight

" ===== Other languages =====
let g:python_highlight_all = 1
let g:is_bash = 1
let g:markdown_fenced_languages = ['python', 'bash=sh', 'go', 'vim']

" ===== Completion =====
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" ===== Keys =====
let mapleader = ' '
nnoremap <leader>e :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>f :Rg<CR>

" ===== Debug =====
nnoremap <leader>db :DlvToggleBreakpoint<CR>
nnoremap <leader>dd :DlvDebug<CR>
nnoremap <leader>dt :DlvTestCurrent<CR>
nnoremap <leader>dc :DlvClearAll<CR>

" ===== Go =====
for s:opt in ['functions', 'function_calls', 'function_parameters',
      \ 'types', 'fields', 'operators', 'format_strings', 'build_constraints']
  let g:go_highlight_{s:opt} = 1
endfor

augroup Go
  autocmd!
  autocmd User LspSetup call LspOptionsSet(#{semanticHighlight: v:true})
  autocmd User LspSetup call LspAddServer([#{
        \ name: 'gopls',
        \ filetype: ['go'],
        \ path: 'gopls',
        \ args: ['serve'],
        \ syncInit: v:true,
        \ initializationOptions: #{semanticTokens: v:true},
        \ }])
  autocmd FileType go nnoremap <buffer> gd :LspGotoDefinition<CR>
  autocmd FileType go nnoremap <buffer> gr :LspShowReferences<CR>
  autocmd FileType go nnoremap <buffer> K  :LspHover<CR>
  autocmd FileType go nnoremap <buffer> <leader>r :LspRename<CR>
  autocmd BufWritePre *.go LspFormat
augroup END
