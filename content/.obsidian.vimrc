" Note: In Obsidian 1.7.2 and beyond, <CR> needs to be added for normal mode Ex command mappings

" Have j and k navigate visual lines rather than logical ones
nmap j gj
nmap k gk

" I like using H and L for beginning/end of line
nmap H ^
nmap L $

" Yank to system clipboard
set clipboard=unnamed

" Go back and forward with Ctrl+O and Ctrl+I
" (make sure to remove default Obsidian shortcuts for these to work)
" exmap back obcommand app:go-back
" nmap <C-o> :back<CR>
" exmap forward obcommand app:go-forward
" nmap <C-i> :forward<CR>
 
" Also works
nmap <C-w>h :obcommand<space>workspace:split-horizontal<CR>

"  Emulate Folding https://vimhelp.org/fold.txt.html#fold-commands
exmap foldtoggle obcommand editor:toggle-fold
" nmap za :foldtoggle<CR>
nmap zz :foldtoggle<CR>

exmap unfoldall obcommand editor:unfold-all
nmap zA :unfoldall<CR>
 
exmap foldall obcommand editor:fold-all
nmap za :foldall<CR>
 
