" Run with: vim -Nu NONE -n -es -S test/blockwise.vim
set nocompatible
execute 'source' fnameescape(expand('<sfile>:p:h:h') . '/plugin/surround.vim')

function! s:check(keys, expected) abort
  enew!
  call setline(1, ['tags[id..def.type] = true', 'tags[id..def.name] = true'])
  call cursor(1, 8)
  call feedkeys("\<C-V>ljS" . a:keys, 'xt')
  call assert_equal(a:expected, getline(1, '$'))
endfunction

call s:check('  ', ['tags[id .. def.type] = true', 'tags[id .. def.name] = true'])
call s:check(')', ['tags[id(..)def.type] = true', 'tags[id(..)def.name] = true'])
call s:check(' (', ['tags[id(  ..  )def.type] = true', 'tags[id(  ..  )def.name] = true'])
if len(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!
