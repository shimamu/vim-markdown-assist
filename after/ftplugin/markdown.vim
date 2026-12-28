" GFM Specification: 0.29-gfm (2019-04-06)
" https://github.github.com/gfm/

" Global options {{{1
" Table formatting {{{2
" Minimum cell width {{{3
if !exists('g:MD_TABLE_CELL_MIN_WIDTH')
  let g:MD_TABLE_CELL_MIN_WIDTH = 0
endif

" Mappings {{{2
" Default mappings {{{3
if get(g:, 'markdown_assist_enable_default_mappings', 1)
  nmap <Leader>m [mda]
  xmap <Leader>m [mda]

  nmap [mda]h [mda-hd]
  nmap <buffer> [mda-hd]i <Plug>(mda-heading-insert)
  nmap <buffer> [mda-hd]u <Plug>(mda-heading-unwrap)
  nmap <buffer> [mda-hd]d <Plug>(mda-heading-delete)

  nmap [mda]f [mda-fc]
  xmap [mda]f [mda-fc]
  nmap <buffer> [mda-fc]w <Plug>(mda-fenced-code-wrap)
  xmap <buffer> [mda-fc]w <Plug>(mda-fenced-code-wrap)

  nmap [mda]r [mda-lr]
  nmap <buffer> [mda-lr]i <Plug>(mda-link-ref-insert)
  xmap <buffer> [mda-lr]i <Plug>(mda-link-ref-insert)

  nmap [mda]t [mda-tb]
  xmap [mda]t [mda-tb]
  nmap <buffer> [mda-tb]w <Plug>(mda-table-wrap)
  xmap <buffer> [mda-tb]w <Plug>(mda-table-wrap)
  nmap <buffer> [mda-tb]f <Plug>(mda-table-format)
  nmap <buffer> [mda-tb]I <Plug>(mda-table-add-column-left)
  nmap <buffer> [mda-tb]A <Plug>(mda-table-add-column-right)
  nmap <buffer> [mda-tb]yy <Plug>(mda-table-yank-column)
  nmap <buffer> [mda-tb]P <Plug>(mda-table-paste-column-left)
  nmap <buffer> [mda-tb]p <Plug>(mda-table-paste-column-right)
  nmap <buffer> [mda-tb]dd <Plug>(mda-table-delete-column)
  nmap <buffer> [mda-tb]i <Plug>(mda-table-insert-cell)
  nmap <buffer> [mda-tb]x <Plug>(mda-table-delete-cell)
  nmap <buffer> <S-Tab> <Plug>(mda-table-move-cursor-left)
  nmap <buffer> <Tab> <Plug>(mda-table-move-cursor-right)

  nmap [mda]q [mda-qt]
  xmap [mda]q [mda-qt]
  nmap <buffer> [mda-qt]i <Plug>(mda-quote-insert)
  xmap <buffer> [mda-qt]i <Plug>(mda-quote-insert)
  nmap <buffer> [mda-qt]f <Plug>(mda-quote-format)
  xmap <buffer> [mda-qt]f <Plug>(mda-quote-format)
  nmap <buffer> [mda-qt]u <Plug>(mda-quote-unwrap)
  xmap <buffer> [mda-qt]u <Plug>(mda-quote-unwrap)
  nmap <buffer> [mda-qt]d <Plug>(mda-quote-delete)
  xmap <buffer> [mda-qt]d <Plug>(mda-quote-delete)

  nmap [mda]u [mda-bl]
  xmap [mda]u [mda-bl]
  nmap <buffer> [mda-bl]i <Plug>(mda-bullet-insert)
  xmap <buffer> [mda-bl]i <Plug>(mda-bullet-insert)
  xmap <buffer> [mda-bl]I <Plug>(mda-bullet-insert-recursive)
  nmap <buffer> [mda-bl]F <Plug>(mda-bullet-format-dash)
  xmap <buffer> [mda-bl]f <Plug>(mda-bullet-format)
  xmap <buffer> [mda-bl]F <Plug>(mda-bullet-format-dash)
  nmap <buffer> [mda-bl]d <Plug>(mda-bullet-delete)
  xmap <buffer> [mda-bl]d <Plug>(mda-bullet-delete)
  " Unwrap is currently an alias for delete.
  nmap <buffer> [mda-bl]u <Plug>(mda-bullet-delete)
  xmap <buffer> [mda-bl]u <Plug>(mda-bullet-delete)

  imap <buffer> <CR> <Plug>(mda-list-continue-prev)
  nmap <buffer> o <Plug>(mda-list-continue-prev)
  nmap <buffer> O <Plug>(mda-list-continue-next)

  nmap [mda]o [mda-ol]
  xmap [mda]o [mda-ol]
  nmap <buffer> [mda-ol]i <Plug>(mda-ordered-insert)
  xmap <buffer> [mda-ol]i <Plug>(mda-ordered-insert)
  xmap <buffer> [mda-ol]I <Plug>(mda-ordered-insert-recursive)
  nmap <buffer> [mda-ol]F <Plug>(mda-ordered-format-dot)
  xmap <buffer> [mda-ol]f <Plug>(mda-ordered-format)
  xmap <buffer> [mda-ol]F <Plug>(mda-ordered-format-dot)
  xmap <buffer> [mda-ol]n <Plug>(mda-ordered-renumber-keep)
  xmap <buffer> [mda-ol]N <Plug>(mda-ordered-renumber-one)
  nmap <buffer> [mda-ol]d <Plug>(mda-ordered-delete)
  xmap <buffer> [mda-ol]d <Plug>(mda-ordered-delete)
  " Unwrap is currently an alias for delete.
  nmap <buffer> [mda-ol]u <Plug>(mda-ordered-delete)
  xmap <buffer> [mda-ol]u <Plug>(mda-ordered-delete)

  nmap [mda]k [mda-tl]
  xmap [mda]k [mda-tl]
  nmap <buffer> [mda-tl]i <Plug>(mda-task-insert)
  xmap <buffer> [mda-tl]i <Plug>(mda-task-insert)
  xmap <buffer> [mda-tl]I <Plug>(mda-task-insert-recursive)
  nmap <buffer> [mda-tl]k <Plug>(mda-task-done)
  xmap <buffer> [mda-tl]k <Plug>(mda-task-done)
  nmap <buffer> [mda-tl]<Space> <Plug>(mda-task-undone)
  xmap <buffer> [mda-tl]<Space> <Plug>(mda-task-undone)
  nmap <buffer> [mda-tl]t <Plug>(mda-task-toggle)
  xmap <buffer> [mda-tl]t <Plug>(mda-task-toggle)
  nmap <buffer> [mda-tl]s <Plug>(mda-task-sort)
  nmap <buffer> [mda-tl]S <Plug>(mda-task-sort-recursive)
  nmap <buffer> [mda-tl]u <Plug>(mda-task-unwrap)
  xmap <buffer> [mda-tl]u <Plug>(mda-task-unwrap)
  nmap <buffer> [mda-tl]d <Plug>(mda-task-delete)
  xmap <buffer> [mda-tl]d <Plug>(mda-task-delete)

  nmap [mda]c [mda-cd]
  xmap [mda]c [mda-cd]
  nmap <buffer> [mda-cd]w <Plug>(mda-code-wrap)
  xmap <buffer> [mda-cd]w <Plug>(mda-code-wrap)
  nmap <buffer> [mda-cd]u <Plug>(mda-code-unwrap)

  nmap [mda]b [mda-bd]
  xmap [mda]b [mda-bd]
  nmap <buffer> [mda-bd]w <Plug>(mda-bold-wrap)
  xmap <buffer> [mda-bd]w <Plug>(mda-bold-wrap)
  nmap <buffer> [mda-bd]u <Plug>(mda-bold-unwrap)

  nmap [mda]i [mda-it]
  xmap [mda]i [mda-it]
  nmap <buffer> [mda-it]w <Plug>(mda-italic-wrap)
  xmap <buffer> [mda-it]w <Plug>(mda-italic-wrap)
  nmap <buffer> [mda-it]u <Plug>(mda-italic-unwrap)

  nmap [mda]s [mda-st]
  xmap [mda]s [mda-st]
  nmap <buffer> [mda-st]w <Plug>(mda-strikethrough-wrap)
  xmap <buffer> [mda-st]w <Plug>(mda-strikethrough-wrap)
  nmap <buffer> [mda-st]u <Plug>(mda-strikethrough-unwrap)

  nmap [mda]w [mda-wr]
  nmap <buffer> [mda-wr]u <Plug>(mda-wrapper-unwrap)

  nmap [mda]n [mda-ln]
  xmap [mda]n [mda-ln]
  " nmap <buffer> <Leader>mai <Plug>(mda-link-clip-no-title-before)
  " nmap <buffer> <Leader>maa <Plug>(mda-link-clip-no-title-after)
  nmap <buffer> [mda-ln]i <Plug>(mda-link-clip-title-before)
  nmap <buffer> [mda-ln]a <Plug>(mda-link-clip-title-after)
  " nmap <buffer> <Leader>mapp <Plug>(mda-link-reg-no-title-before)
  " nmap <buffer> <Leader>maPP <Plug>(mda-link-reg-no-title-after)
  nmap <buffer> [mda-ln]P <Plug>(mda-link-reg-title-before)
  nmap <buffer> [mda-ln]p <Plug>(mda-link-reg-title-after)
  nmap <buffer> [mda-ln]w <Plug>(mda-link-wrap)
  nmap <buffer> [mda-ln]W <Plug>(mda-link-wrap-auto)
  xmap <buffer> [mda-ln]w <Plug>(mda-link-wrap)
  nmap <buffer> [mda-ln]r <Plug>(mda-link-replace)
  nmap <buffer> [mda-ln]R <Plug>(mda-link-replace-auto)
  xmap <buffer> [mda-ln]r <Plug>(mda-link-replace)

  nmap [mda]x [mda-lt]
  xmap [mda]x [mda-lt]
  nmap <buffer> [mda-lt]w <Plug>(mda-link-text-wrap)
  xmap <buffer> [mda-lt]w <Plug>(mda-link-text-wrap)
  nmap <buffer> [mda-lt]W <Plug>(mda-link-text-wrap-url)
  xmap <buffer> [mda-lt]W <Plug>(mda-link-text-wrap-url)

  nmap [mda]m [mda-im]
  xmap [mda]m [mda-im]
  nmap <buffer> [mda-im]i <Plug>(mda-img-clip-before)
  nmap <buffer> [mda-im]a <Plug>(mda-img-clip-after)
  nmap <buffer> [mda-im]P <Plug>(mda-img-reg-before)
  nmap <buffer> [mda-im]p <Plug>(mda-img-reg-after)
  nmap <buffer> [mda-im]w <Plug>(mda-img-wrap)
  nmap <buffer> [mda-im]W <Plug>(mda-img-wrap-auto)
  xmap <buffer> [mda-im]w <Plug>(mda-img-wrap)

  nmap [mda]a [mda-al]
  xmap [mda]a [mda-al]
  nmap <buffer> [mda-al]w <Plug>(mda-auto-link-wrap)
  nmap <buffer> [mda-al]W <Plug>(mda-auto-link-wrap-auto)
  xmap <buffer> [mda-al]w <Plug>(mda-auto-link-wrap)
endif

" Local options {{{1
" Automatic formatting {{{2
" Comment leader {{{3
setlocal comments=

" Continue comments on Enter {{{3
setlocal formatoptions+=r

" Continue comments with o and O {{{3
setlocal formatoptions+=o

" Numbered list formatting {{{3
setlocal formatoptions+=n

" GFM Spec 4. Leaf blocks {{{1
" 4.2 ATX headings {{{2
" feat: heading insertion (normal mode) {{{3
" constants {{{4
" The number of spaces after a Markdown list marker.
let s:MD_MARKER_SPACE_LEN = 1

" s:md_heading_insert() {{{4
function! s:md_heading_insert(count) abort
  let l:line = getline('.')
  let l:col = col('.')
  let l:current_level = strlen(matchstr(l:line, '^#\+'))

  let l:next_level = min([6, l:current_level + a:count])

  let l:current_mark_len = strlen(matchstr(l:line, '^#\+\s*'))
  let l:line = substitute(l:line, '^#\+\s*', '', '')
  let l:line = repeat('#', l:next_level) . ' ' . l:line

  call setline('.', l:line)
  call cursor(line('.'), l:col - l:current_mark_len + l:next_level + s:MD_MARKER_SPACE_LEN)
endfunction

nnoremap <silent> <Plug>(mda-heading-insert) :<C-u>call <SID>md_heading_insert(v:count1)<CR>

" feat: heading unwrapping (normal mode) {{{3
" s:md_heading_unwrap() {{{4
function! s:md_heading_unwrap(count) abort
  let l:line = getline('.')
  let l:col = col('.')
  let l:current_level = strlen(matchstr(l:line, '^#\+'))

  if l:current_level == 0
    return
  endif

  let l:next_level = max([0, l:current_level - a:count])

  let l:current_mark_len = strlen(matchstr(l:line, '^#\+\s*'))
  let l:line = substitute(l:line, '^#\+\s*', '', '')
  let l:space_len = 0
  if 0 < l:next_level
    let l:line = repeat('#', l:next_level) . ' ' . l:line
    let l:space_len = s:MD_MARKER_SPACE_LEN
  endif

  call setline('.', l:line)
  call cursor(line('.'), l:col - l:current_mark_len + l:next_level + l:space_len)
endfunction

nnoremap <silent> <Plug>(mda-heading-unwrap) :<C-u>call <SID>md_heading_unwrap(v:count1)<CR>

" feat: heading deletion (normal mode) {{{3
" s:md_heading_delete() {{{4
function! s:md_heading_delete() abort
  let l:line = getline('.')
  let l:col = col('.')
  let l:current_mark_len = strlen(matchstr(l:line, '^#\+\s*'))

  if l:current_mark_len == 0
    return
  endif

  let l:line = substitute(l:line, '^#\+\s*', '', '')
  call setline('.', l:line)
  call cursor(line('.'), l:col - l:current_mark_len)
endfunction

nnoremap <silent> <Plug>(mda-heading-delete) :<C-u>call <SID>md_heading_delete()<CR>

" 4.5 Fenced code blocks {{{2
" feat: fenced code block wrapping (normal/visual mode) {{{3
" constants {{{4
const s:MD_FENCED_CODE_BLOCK = '```'

" s:md_fenced_code_block_wrap() {{{4
function! s:md_fenced_code_block_wrap() range abort
  call append(a:lastline, s:MD_FENCED_CODE_BLOCK)
  call append(s:prev(a:firstline), s:MD_FENCED_CODE_BLOCK)

  call cursor(s:next(line('.')), col('.'))
endfunction

nnoremap <silent> <Plug>(mda-fenced-code-wrap) :<C-u>call <SID>md_fenced_code_block_wrap()<CR>
xnoremap <silent> <Plug>(mda-fenced-code-wrap) :<C-u>'<,'>call <SID>md_fenced_code_block_wrap()<CR>

" 4.7 Link reference definitions {{{2
" feat: link reference definition insertion (normal/visual mode) {{{3
" s:md_link_reference_definition_insert() {{{4
function! s:md_link_reference_definition_insert() range abort
  for l:lnum in range(a:firstline, a:lastline)
    let l:line = getline(l:lnum)

    if l:line =~# '^\s*\[\]:'
      continue
    endif

    let l:line = substitute(l:line, '^\(\s*\)', '\1[]: ', '')
    call setline(l:lnum, l:line)
  endfor
endfunction

nnoremap <silent> <Plug>(mda-link-ref-insert) :<C-u>call <SID>md_link_reference_definition_insert()<CR>
xnoremap <silent> <Plug>(mda-link-ref-insert) :<C-u>'<,'>call <SID>md_link_reference_definition_insert()<CR>

" feat: link label insertion (insert mode) {{{3
" s:md_link_label_insert() {{{4
function! s:md_link_label_insert(findstart, base) abort
  if a:findstart
    " Return the cursor position as the start of completion.
    return s:to_byte_idx(col('.'))
  endif

  let l:matches = []
  let l:seen = {}
  let l:max_width = 0
  let l:definitions = []

  " Collect link reference definitions.
  for l:lnum in range(1, line('$'))
    let l:line = getline(l:lnum)
    let l:match = matchlist(l:line, '^\s*\[\([^]]\+\)\]:\s*\(.\+\)$')

    if empty(l:match)
      continue
    endif

    let l:label = l:match[1]
    let l:key = tolower(substitute(l:label, '\s\+', ' ', 'g'))

    if has_key(l:seen, l:key)
      continue
    endif

    let l:seen[l:key] = 1

    call add(l:definitions, {
          \ 'label': l:label,
          \ 'destination': l:match[2],
          \ })

    let l:max_width = max([l:max_width, strdisplaywidth(l:label)])
  endfor

  " Create completion candidates.
  for l:item in l:definitions
    let l:abbr = printf(
          \ '[%s]%s: %s',
          \ l:item.label,
          \ repeat(' ', l:max_width - strdisplaywidth(l:item.label)),
          \ l:item.destination)

    call add(l:matches, {
          \ 'word': '[' . l:item.label . ']',
          \ 'abbr': l:abbr,
          \ })
  endfor

  " Sort candidates by label.
  call sort(l:matches, {a, b -> a.word ># b.word ? 1 : a.word <# b.word ? -1 : 0})

  return l:matches
endfunction

let &l:completefunc = expand('<SID>') . 'md_link_label_insert'

inoremap <buffer> <C-l> <C-x><C-u>

" 4.10 Tables (extension) {{{2
" feat: table wrapping (normal/visual mode) {{{3
" constants {{{4
const s:MD_ALIGNMENT_LEFT = ':-'
const s:MD_ALIGNMENT_CENTER = ':-:'
const s:MD_ALIGNMENT_RIGHT = '-:'
const s:MD_ALIGNMENT_NONE = '-'

" s:md_table_wrap() {{{4
function! s:md_table_wrap() range abort
  if s:is_table_line(line('.'))
    call s:format_table()
    return
  endif

  let l:start_lnum = min([a:firstline, a:lastline])
  let l:end_lnum = max([a:firstline, a:lastline])

  let l:cursor_lnum = l:end_lnum
  let l:cursor_col = col('.')
  let [l:cursor_lnum, l:cursor_col] = s:convert_csv_to_table(l:start_lnum, l:end_lnum, l:cursor_lnum, l:cursor_col)
  call cursor(l:cursor_lnum, l:cursor_col)
  call s:format_table()
endfunction

nnoremap <Plug>(mda-table-wrap) :<C-u>call <SID>md_table_wrap()<CR>
xnoremap <Plug>(mda-table-wrap) :<C-u>'<,'>call <SID>md_table_wrap()<CR>

" s:is_table_line() {{{4
function! s:is_table_line(lnum)
  return getline(a:lnum) =~# '^\s*|'
endfunction

" s:convert_csv_to_table() {{{4
function! s:convert_csv_to_table(start_lnum, end_lnum, cursor_lnum, cursor_col)
  let l:lines = getline(a:start_lnum, a:end_lnum)
  let l:cursor_lnum = a:cursor_lnum
  let l:cursor_col = a:cursor_col
  let l:table = []
  let l:has_previous_table = (1 < a:start_lnum)
        \ && s:is_table_line(s:prev(a:start_lnum))

  for l:line in l:lines
    let l:line = substitute(l:line, ',', '|', 'g')

    if l:line !~# '^\s*|'
      let l:line = '|' . l:line
    endif

    if l:line !~# '|\s*$'
      let l:line .= '|'
    endif

    call add(l:table, l:line)
  endfor
  let l:cursor_col += 1

  if !l:has_previous_table
    " Insert a centered alignment row after the first row.
    let l:column_count = len(split(l:lines[0], ',', 1))
    let l:separator = repeat([s:MD_ALIGNMENT_CENTER], l:column_count)
    call insert(l:table, s:build_table_row(l:separator), 1)
    let l:cursor_lnum += 1

    " Add an empty data row when only one row is selected.
    if len(l:lines) == 1
      let l:blank_cells = repeat([''], l:column_count)
      call add(l:table, s:build_table_row(l:blank_cells))
      let l:cursor_lnum -= 1
    endif
  endif

  call s:replace_lines(a:start_lnum, a:end_lnum, l:table)
  return [l:cursor_lnum, l:cursor_col]
endfunction

"s:build_table_row() {{{4
function! s:build_table_row(cells)
  return '|' . join(a:cells, '|') . '|'
endfunction

" s:replace_lines() {{{4
function! s:replace_lines(start_lnum, end_lnum, lines)
  call append(s:prev(a:start_lnum), a:lines)
  call deletebufline('%',
        \ a:start_lnum + len(a:lines),
        \ a:start_lnum + len(a:lines) + a:end_lnum - a:start_lnum)
endfunction

"s:format_table() {{{4
function! s:format_table()
  let l:lnum = line('.')
  let l:line = getline(l:lnum)
  let l:cursor_col = col('.')
  let l:is_pipe = strpart(l:line, s:to_idx(l:cursor_col), 1) ==# '|'
  let l:cell_info = s:get_table_cursor_cell_info(l:lnum, l:cursor_col)

  " Save the cursor position within the current cell.
  let l:cursor_offset_from_leading = l:cursor_col - s:next(l:cell_info.left_pipe_col)
  let l:leading_len = strlen(l:cell_info.leading_str)
  let l:content_len = strlen(l:cell_info.content_str)

  " Classify the cursor position within the cell.
  " |         cell contents         |
  "  <-- 1 --><---- 2 ----><-- 3 -->
  "  1. leading
  "  2. content
  "  3. trailing
  if l:content_len == 0
    let l:cursor_area = 'trailing'
    let l:cursor_offset_in_area = l:cursor_offset_from_leading
  elseif l:cursor_offset_from_leading < l:leading_len
    let l:cursor_area = 'leading'
  elseif l:cursor_offset_from_leading < l:leading_len + l:content_len
    let l:cursor_area = 'content'
    let l:cursor_offset_in_area = l:cursor_offset_from_leading - l:leading_len
  else
    let l:cursor_area = 'trailing'
    let l:cursor_offset_in_area = l:cursor_offset_from_leading
          \ - l:leading_len - l:content_len
  endif

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)

  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:rows = []
  let l:column_widths = []

  " Parse rows and determine column widths.
  for l:line in l:lines
    let l:cells = s:parse_table_row(l:line)

    if s:is_separator_row(l:cells)
      let l:cells = map(l:cells, 's:get_alignment(v:val)')
      call add(l:rows, {'separator': 1, 'cells': l:cells})
    else
      call add(l:rows, {'separator': 0, 'cells': l:cells})
    endif

    for l:i in range(len(l:cells))
      if len(l:column_widths) <= l:i
        call add(l:column_widths, 0)
      endif

      let l:column_widths[l:i] = max([
            \ l:column_widths[l:i],
            \ strdisplaywidth(l:cells[l:i]),
            \ ])
    endfor
  endfor

  let l:column_count = len(l:column_widths)

  if l:column_count == 0
    return
  endif

  " Ensure every row has the same number of columns.
  for l:row in l:rows
    while len(l:row.cells) < l:column_count
      call add(l:row.cells, '')
    endwhile
  endfor

  " Format rows.
  let l:formatted = []

  for l:row in l:rows
    let l:cells = []

    for l:i in range(l:column_count)
      let l:column_width = l:column_widths[l:i]

      if l:row.separator
        let l:alignment = get(l:row.cells, l:i, s:MD_ALIGNMENT_NONE)
        let l:cell = repeat('-', l:column_width)

        if l:alignment ==# s:MD_ALIGNMENT_LEFT || l:alignment ==# s:MD_ALIGNMENT_CENTER
          let l:cell = substitute(l:cell, '^-', ':', '')
        endif

        if l:alignment ==# s:MD_ALIGNMENT_RIGHT || l:alignment ==# s:MD_ALIGNMENT_CENTER
          let l:cell = substitute(l:cell, '-$', ':', '')
        endif
      else
        let l:cell = l:row.cells[l:i]
        let l:cell .= repeat(' ', l:column_width - strdisplaywidth(l:cell))
      endif

      call add(l:cells, ' ' . l:cell . ' ')
    endfor

    call add(l:formatted, s:build_table_row(l:cells))
  endfor

  " Restore the cursor position within the formatted cell.
  let l:formatted_line = l:formatted[l:lnum - l:start_lnum]
  let l:formatted_cell_info =
        \ s:get_table_cell_info(l:formatted_line, l:cell_info.cell_idx)

  if l:cursor_area ==# 'leading'
    let l:cursor_offset_in_formatted_cell = strlen(l:formatted_cell_info.leading_str)
  elseif l:cursor_area ==# 'content'
    let l:cursor_offset_in_formatted_cell = strlen(l:formatted_cell_info.leading_str)
          \ + min([
          \   l:cursor_offset_in_area,
          \   max([0, s:to_idx(strlen(l:formatted_cell_info.content_str))]),
          \ ])
  else
    let l:formatted_trailing_len = strlen(l:formatted_cell_info.trailing_str)
    let l:formatted_content_len = strlen(l:formatted_cell_info.content_str)

    if l:formatted_trailing_len <= s:MD_MARKER_SPACE_LEN
      let l:cursor_offset_in_formatted_cell = strlen(l:formatted_cell_info.leading_str)
            \ + max([0, s:to_idx(l:formatted_content_len)])
    else
      let l:cursor_offset_in_formatted_cell = strlen(l:formatted_cell_info.leading_str)
            \ + l:formatted_content_len
            \ + min([l:cursor_offset_in_area, s:prev(s:to_idx(l:formatted_trailing_len))])
    endif
  endif

  let l:formatted_cursor_col = l:formatted_cell_info.left_pipe_col
  if !l:is_pipe
    let l:formatted_cursor_col = s:next(l:formatted_cursor_col) + l:cursor_offset_in_formatted_cell
  endif

  call setline(l:start_lnum, l:formatted)
  call cursor(l:lnum, l:formatted_cursor_col)
endfunction

" s:get_table_cursor_cell_info() {{{4
function! s:get_table_cursor_cell_info(lnum, cursor_col) abort
  let l:line = getline(a:lnum)
  let l:before_cursor_str = strpart(l:line, 0, a:cursor_col)
  let l:cell_idx = s:to_idx(
        \ count(split(l:before_cursor_str, '\zs'), '|'))

  return s:get_table_cell_info(l:line, l:cell_idx)
endfunction

" s:get_table_cell_info() {{{4
function! s:get_table_cell_info(line, cell_idx) abort
  let l:left_pipe_col = s:to_col(
        \ match(a:line, '|', 0, s:to_count(a:cell_idx)))
  let l:right_pipe_col = s:to_col(
        \ stridx(a:line, '|', s:to_idx(s:next(l:left_pipe_col))))

  let l:cell_str = strpart(
        \ a:line,
        \ s:to_idx(s:next(l:left_pipe_col)),
        \ s:count_between(l:left_pipe_col, l:right_pipe_col),
        \ )

  let l:leading_str = matchstr(l:cell_str, '^\s*')
  let l:trailing_str = matchstr(l:cell_str, '\s*$')
  let l:content_str = strpart(
        \ l:cell_str,
        \ strlen(l:leading_str),
        \ max([
        \   0,
        \   strlen(l:cell_str) - strlen(l:leading_str) - strlen(l:trailing_str),
        \ ]),
        \ )
  if strlen(l:content_str) == 0
    let l:leading_str = ''
  endif

  return {
        \ 'left_pipe_col': l:left_pipe_col,
        \ 'right_pipe_col': l:right_pipe_col,
        \ 'cell_idx': a:cell_idx,
        \ 'leading_str': l:leading_str,
        \ 'content_str': l:content_str,
        \ 'trailing_str': l:trailing_str,
        \ }
endfunction

"s:parse_table_row() {{{4
function! s:parse_table_row(line)
  let l:line = substitute(a:line, '^\s*|\s*', '', '')
  let l:line = substitute(l:line, '\s*|$', '', '')
  let l:cells = split(l:line, '|', 1)

  return map(l:cells, 'trim(v:val)')
endfunction

" s:get_table_range() {{{4
function! s:get_table_range(lnum)
  let l:start_lnum = a:lnum
  let l:end_lnum = a:lnum

  while 1 < l:start_lnum && s:is_table_line(s:prev(l:start_lnum))
    let l:start_lnum -= 1
  endwhile

  while l:end_lnum < line('$') && s:is_table_line(s:next(l:end_lnum))
    let l:end_lnum += 1
  endwhile

  return [l:start_lnum, l:end_lnum]
endfunction

" s:is_separator_row() {{{4
function! s:is_separator_row(cells)
  return !empty(a:cells)
        \ && empty(filter(copy(a:cells), 'v:val !~# "^:*-\\+:*$"'))
endfunction

" s:get_alignment() {{{4
function! s:get_alignment(cell)
  let l:is_left = a:cell =~# '^:'
  let l:is_right = a:cell =~# ':$'

  if l:is_left && l:is_right
    return s:MD_ALIGNMENT_CENTER
  elseif l:is_left
    return s:MD_ALIGNMENT_LEFT
  elseif l:is_right
    return s:MD_ALIGNMENT_RIGHT
  endif

  return s:MD_ALIGNMENT_NONE
endfunction

" feat: table formatting (normal mode) {{{3
" s:md_table_format() {{{4
function! s:md_table_format(...)
  call s:format_table()
endfunction

nnoremap <silent> <Plug>(mda-table-format) :<C-u>call <SID>md_table_format()<CR>

" feat: table column insertion (normal mode) {{{3
" s:md_table_add_column() {{{4
function! s:md_table_add_column(side)
  let l:direction = a:side ==# 'left'
        \ ? s:TO_LEFT
        \ : s:TO_RIGHT

  call s:add_table_column(l:direction)
endfunction

nnoremap <silent> <Plug>(mda-table-add-column-left) :<C-u>call <SID>md_table_add_column('left')<CR>
nnoremap <silent> <Plug>(mda-table-add-column-right) :<C-u>call <SID>md_table_add_column('right')<CR>

" s:add_table_column() {{{4
function! s:add_table_column(direction)
  if !s:is_table_line(line('.'))
    return
  endif

  let l:lnum = line('.')
  let l:column_idx = s:get_operation_target_table_column_idx(l:lnum, col('.'))

  " Fill missing cells before adding a column.
  call s:format_table()

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)

  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:formatted = []
  let l:insert_column_idx = a:direction ==# s:TO_LEFT
        \ ? l:column_idx
        \ : s:next(l:column_idx)

  for l:line in l:lines
    let l:cells = s:parse_table_row(l:line)

    let l:cell = s:is_separator_row(l:cells)
          \ ? s:MD_ALIGNMENT_CENTER
          \ : ''
    call insert(l:cells, l:cell, l:insert_column_idx)

    call add(l:formatted, s:build_table_row(l:cells))
  endfor

  call s:replace_lines(l:start_lnum, l:end_lnum, l:formatted)

  call cursor(l:lnum, 1)
  call s:format_table()

  call s:move_cursor_to_table_cell(l:start_lnum, l:insert_column_idx)
endfunction

" s:get_operation_target_table_column_idx() {{{4
function! s:get_operation_target_table_column_idx(lnum, col) abort
  let l:cell_info = s:get_table_cursor_cell_info(a:lnum, a:col)

  if l:cell_info.right_pipe_col == 0
    return max([0, s:prev(l:cell_info.cell_idx)])
  endif

  return l:cell_info.cell_idx
endfunction

" s:move_cursor_to_table_cell() {{{4
function! s:move_cursor_to_table_cell(lnum, column_idx) abort
  let l:line = getline(a:lnum)
  let l:boundary_col = 0

  for l:i in range(s:to_count(a:column_idx))
    let l:boundary_col = s:to_col(
          \ match(l:line, '|', l:boundary_col))
  endfor

  call cursor(
        \ a:lnum,
        \ s:next(l:boundary_col + s:MD_MARKER_SPACE_LEN),
        \ )
endfunction

" feat: table column yank (normal mode) {{{3
" s:md_table_yank_column() {{{4
function! s:md_table_yank_column(register) abort
  if !s:is_table_line(line('.'))
    return
  endif

  let l:column_idx = s:get_operation_target_table_column_idx(line('.'), col('.'))

  let [l:start_lnum, l:end_lnum] = s:get_table_range(line('.'))
  let l:column = []

  for l:line in getline(l:start_lnum, l:end_lnum)
    let l:cells = s:parse_table_row(l:line)
    call add(l:column, get(l:cells, l:column_idx, ''))
  endfor

  if a:register !=# '_'
    call setreg(a:register, l:column, 'V')
  endif
endfunction

nnoremap <silent> <Plug>(mda-table-yank-column) :<C-u>call <SID>md_table_yank_column(v:register)<CR>

" feat: table column pasting (normal mode) {{{3
" s:md_table_paste_column() {{{4
function! s:md_table_paste_column(side, register) abort
  let l:direction = a:side ==# 'left'
        \ ? s:TO_LEFT
        \ : s:TO_RIGHT

  call s:paste_table_column(l:direction, a:register)
endfunction

nnoremap <silent> <Plug>(mda-table-paste-column-left) :<C-u>call <SID>md_table_paste_column('left', v:register)<CR>
nnoremap <silent> <Plug>(mda-table-paste-column-right) :<C-u>call <SID>md_table_paste_column('right', v:register)<CR>

" s:paste_table_column() {{{4
function! s:paste_table_column(direction, register) abort
  if !s:is_table_line(line('.'))
    return
  endif

  let l:lnum = line('.')
  let l:column_idx = s:get_operation_target_table_column_idx(l:lnum, col('.'))

  " Get the column from the register.
  let l:column = getreg(a:register, 1, 1)

  if empty(l:column)
    return
  endif

  " Fill missing cells before pasting a column.
  call s:format_table()

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)
  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:column_count = len(s:parse_table_row(l:lines[0]))
  let l:insert_column_idx = a:direction ==# s:TO_LEFT
        \ ? l:column_idx
        \ : s:next(l:column_idx)

  if trim(get(l:column, 1, '')) !~# '^:\?-\+:\?$'
    call insert(l:column, s:MD_ALIGNMENT_CENTER, 1)
  endif

  " Add rows when the register contains more rows than the table.
  while len(l:lines) < len(l:column)
    let l:blank_cells = repeat([''], l:column_count)
    call append(l:end_lnum, s:build_table_row(l:blank_cells))
    let l:end_lnum = s:next(l:end_lnum)
    call add(l:lines, getline(l:end_lnum))
  endwhile

  " Insert the column into every row.
  let l:formatted = []

  for l:i in range(len(l:lines))
    let l:cells = s:parse_table_row(l:lines[l:i])
    let l:cell = get(l:column, l:i, '')

    call insert(l:cells, l:cell, l:insert_column_idx)
    call add(l:formatted, s:build_table_row(l:cells))
  endfor

  call s:replace_lines(l:start_lnum, l:end_lnum, l:formatted)

  call cursor(l:start_lnum, 1)
  call s:format_table()

  call s:move_cursor_to_table_cell(l:start_lnum, l:insert_column_idx)
endfunction

" feat: table column deletion (normal mode) {{{3
" s:md_table_delete_column() {{{4
function! s:md_table_delete_column(register) abort
  if !s:is_table_line(line('.'))
    return
  endif

  let l:lnum = line('.')
  let l:column_idx = s:get_operation_target_table_column_idx(l:lnum, col('.'))

  " Fill missing cells before removing a column.
  call s:format_table()

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)
  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:column_count = len(s:parse_table_row(l:lines[0]))

  " Collect the specified column for the register.
  if a:register !=# '_'
    let l:column = []

    for l:line in l:lines
      let l:cells = s:parse_table_row(l:line)
      call add(l:column, l:cells[l:column_idx])
    endfor

    call setreg(a:register, l:column, 'V')
  endif

  " Handle the last remaining column.
  if l:column_count == 1
    let l:has_content = 0

    for l:line in l:lines
      let l:cells = s:parse_table_row(l:line)

      if !s:is_separator_row(l:cells) && !empty(trim(l:cells[0]))
        let l:has_content = 1
        break
      endif
    endfor

    " Remove the entire table when all cells are empty.
    if !l:has_content
      call deletebufline('%', l:start_lnum, l:end_lnum)
      call cursor(min([l:start_lnum, line('$')]), 1)
      return
    endif

    " Clear all cells while preserving the table structure.
    let l:formatted = []

    for l:line in l:lines
      let l:cells = s:parse_table_row(l:line)

      if !s:is_separator_row(l:cells)
        let l:cells[0] = ''
      endif

      call add(l:formatted, s:build_table_row(l:cells))
    endfor
  else
    " Remove the specified column from every row.
    let l:formatted = []

    for l:line in l:lines
      let l:cells = s:parse_table_row(l:line)
      call remove(l:cells, l:column_idx)
      call add(l:formatted, s:build_table_row(l:cells))
    endfor
  endif

  call s:replace_lines(l:start_lnum, l:end_lnum, l:formatted)

  call cursor(l:lnum, 1)
  call s:format_table()

  " Move the cursor to the remaining column.
  let l:target_column_idx = max([
        \ min([
        \ l:column_idx,
        \ l:column_count - 2,
        \ ]),
        \ 0,
        \ ])

  call s:move_cursor_to_table_cell(l:lnum, l:target_column_idx)
endfunction

nnoremap <silent> <Plug>(mda-table-delete-column) :<C-u>call <SID>md_table_delete_column(v:register)<CR>

" feat: table cell insertion (normal mode) {{{3
" s:md_table_insert_cell() {{{4
function! s:md_table_insert_cell() abort
  if !s:is_table_line(line('.'))
    return
  endif

  let l:lnum = line('.')
  let l:column_idx = s:get_operation_target_table_column_idx(l:lnum, col('.'))

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)

  " Skip the header and separator rows.
  if l:lnum <= s:next(l:start_lnum)
    return
  endif

  " Fill missing cells before inserting a cell.
  call s:format_table()

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)
  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:first_idx = l:lnum - l:start_lnum
  let l:column_values = []

  " Collect the cells to be shifted down.
  for l:i in range(l:first_idx, len(l:lines) - 1)
    let l:cells = s:parse_table_row(l:lines[l:i])
    call add(l:column_values, l:cells[l:column_idx])
  endfor

  let l:column_count = len(s:parse_table_row(l:lines[0]))

  " Add a new row only when the last cell contains content.
  if !empty(trim(l:column_values[-1]))
    call append(
          \ l:end_lnum,
          \ s:build_table_row(repeat([''], l:column_count)))
  endif

  " Shift the cells down and clear the cell at the cursor row.
  for l:i in range(len(l:column_values))
    let l:cells = s:parse_table_row(l:lines[l:first_idx + l:i])

    let l:cells[l:column_idx] = l:i == 0
          \ ? ''
          \ : l:column_values[s:prev(l:i)]

    call setbufline('%', l:start_lnum + l:first_idx + l:i,
          \ s:build_table_row(l:cells))
  endfor

  " Move the last cell to the newly added row.
  if !empty(trim(l:column_values[-1]))
    let l:cells = repeat([''], l:column_count)
    let l:cells[l:column_idx] = l:column_values[-1]
    call setbufline('%', l:end_lnum + 1, s:build_table_row(l:cells))
  endif

  call cursor(l:lnum, 1)
  call s:format_table()

  call s:move_cursor_to_table_cell(l:lnum, l:column_idx)
endfunction

nnoremap <silent> <Plug>(mda-table-insert-cell) :<C-u>call <SID>md_table_insert_cell()<CR>

" feat: table cell deletion (normal mode) {{{3
" s:md_table_delete_cell() {{{4
function! s:md_table_delete_cell() abort
  if !s:is_table_line(line('.'))
    return
  endif

  let l:lnum = line('.')
  let l:column_idx = s:get_operation_target_table_column_idx(l:lnum, col('.'))

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)

  " Skip the header and separator rows.
  if l:lnum <= s:next(l:start_lnum)
    return
  endif

  " Fill missing cells before deleting a cell.
  call s:format_table()

  let [l:start_lnum, l:end_lnum] = s:get_table_range(l:lnum)
  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:first_idx = l:lnum - l:start_lnum
  let l:column_values = []

  " Collect the cells to be shifted up.
  for l:i in range(l:first_idx, len(l:lines) - 1)
    let l:cells = s:parse_table_row(l:lines[l:i])
    call add(l:column_values, l:cells[l:column_idx])
  endfor

  " Shift the cells up and clear the last cell.
  for l:i in range(len(l:column_values))
    let l:cells = s:parse_table_row(l:lines[l:first_idx + l:i])

    let l:cells[l:column_idx] = l:i == s:prev(len(l:column_values))
          \ ? ''
          \ : l:column_values[s:next(l:i)]

    call setbufline('%', l:start_lnum + l:first_idx + l:i,
          \ s:build_table_row(l:cells))
  endfor

  " Remove the last row when all its cells are empty.
  if l:end_lnum > l:start_lnum + 2
    let l:last_cells = s:parse_table_row(getline(l:end_lnum))
    let l:has_content = 0

    for l:cell in l:last_cells
      if !empty(trim(l:cell))
        let l:has_content = 1
        break
      endif
    endfor

    if !l:has_content
      call deletebufline('%', l:end_lnum)

      if l:lnum == l:end_lnum
        let l:lnum = s:prev(l:lnum)
      endif
    endif
  endif

  call cursor(l:lnum, 1)
  call s:format_table()

  call s:move_cursor_to_table_cell(l:lnum, l:column_idx)
endfunction

nnoremap <silent> <Plug>(mda-table-delete-cell) :<C-u>call <SID>md_table_delete_cell()<CR>

" feat: table cursor navigation (normal mode) {{{3
" s:md_table_move_cell_cursor() {{{4
function! s:md_table_move_cell_cursor(side) abort
  let l:direction = a:side ==# 'left'
        \ ? s:TO_LEFT
        \ : s:TO_RIGHT
  return s:move_table_cell_cursor(l:direction)
endfunction

nnoremap <expr> <Plug>(mda-table-move-cursor-left) <SID>md_table_move_cell_cursor('left')
nnoremap <expr> <Plug>(mda-table-move-cursor-right) <SID>md_table_move_cell_cursor('right')

" s:move_cursor_table_cell() {{{4
function! s:move_table_cell_cursor(direction) abort
  if !s:is_table_line(line('.'))
    return a:direction ==# s:TO_LEFT ? "\<Tab>" : "\<S-Tab>"
  endif

  let l:target_lnum = line('.')
  let l:target_col = col('.')

  for l:i in range(v:count1)
    let l:target_cell_pos = s:get_adjacent_table_cell_position(l:target_lnum, l:target_col, a:direction)

    if empty(l:target_cell_pos)
      break
    endif

    let l:target_lnum = l:target_cell_pos[0]
    let l:target_col = l:target_cell_pos[1]
  endfor

  return "\<Cmd>call cursor(" . l:target_lnum . ", " . l:target_col . ")\<CR>"
endfunction

" s:get_adjacent_table_cell_position() {{{4
function! s:get_adjacent_table_cell_position(lnum, col, direction) abort
  let [l:start_lnum, l:end_lnum] = s:get_table_range(a:lnum)
  let l:table_row_infos = []

  " Collect data rows and their cell boundaries.
  for l:lnum in range(l:start_lnum, l:end_lnum)
    let l:text = getline(l:lnum)
    let l:cells = s:parse_table_row(l:text)
    let l:boundary_cols = []
    let l:boundary_col = 0

    while 1
      let l:next_boundary_byte_idx = match(l:text, '|', l:boundary_col)

      if l:next_boundary_byte_idx < 0
        break
      endif

      let l:boundary_col = s:to_col(l:next_boundary_byte_idx)
      call add(l:boundary_cols, l:boundary_col)
    endwhile

    if len(l:boundary_cols) < 2
      continue
    endif

    call add(l:table_row_infos, {
          \ 'lnum': l:lnum,
          \ 'boundary_cols': l:boundary_cols,
          \ 'is_separator': s:is_separator_row(l:cells),
          \ })
  endfor

  if empty(l:table_row_infos)
    return []
  endif

  " Find the current row.
  let l:current_row_idx = -1

  for l:i in range(len(l:table_row_infos))
    if l:table_row_infos[l:i].lnum == a:lnum
      let l:current_row_idx = l:i
      break
    endif
  endfor

  if l:current_row_idx < 0
    return []
  endif

  " Find the current cell.
  let l:boundary_cols =
        \ l:table_row_infos[l:current_row_idx].boundary_cols
  let l:cell_count = len(l:boundary_cols) - 1
  let l:current_cell_idx = s:to_idx(l:cell_count)

  for l:i in range(l:cell_count)
    if a:col < l:boundary_cols[s:next(l:i)]
      let l:current_cell_idx = l:i
      break
    endif
  endfor

  " Move to the adjacent cell or row.
  let l:target_row_idx = l:current_row_idx
  let l:target_cell_idx = l:current_cell_idx + a:direction

  if l:target_cell_idx < 0 || l:cell_count <= l:target_cell_idx
    let l:target_row_idx += a:direction

    " Skip alignment rows when moving between data rows.
    while 0 <= l:target_row_idx
          \ && l:target_row_idx < len(l:table_row_infos)
          \ && l:table_row_infos[l:target_row_idx].is_separator
      let l:target_row_idx += a:direction
    endwhile

    if l:target_row_idx < 0
          \ || len(l:table_row_infos) <= l:target_row_idx
      return []
    endif

    if a:direction ==# s:TO_LEFT
      let l:target_cell_idx =
            \ s:get_last_cell_idx(l:table_row_infos[l:target_row_idx])
    else
      let l:target_cell_idx = 0
    endif
  endif

  " Move the cursor to the beginning of the target cell.
  let l:target_row_info = l:table_row_infos[l:target_row_idx]
  let l:line = getline(l:target_row_info.lnum)
  let l:cell_info = s:get_table_cell_info(l:line, l:target_cell_idx)
  let l:trailing_len = strlen(l:cell_info.trailing_str)

  if empty(l:cell_info.content_str)
    if l:trailing_len == s:MD_MARKER_SPACE_LEN
      let l:cursor_col = s:next(l:cell_info.left_pipe_col)
    elseif l:trailing_len > s:MD_MARKER_SPACE_LEN
      let l:cursor_col = s:next(l:cell_info.left_pipe_col)
            \ + s:MD_MARKER_SPACE_LEN
    else
      let l:cursor_col = l:cell_info.left_pipe_col
    endif
  else
    let l:cursor_col = s:next(l:cell_info.left_pipe_col)
          \ + strlen(l:cell_info.leading_str)
  endif

  return [l:target_row_info.lnum, l:cursor_col]
endfunction

" s:get_last_cell_idx() {{{4
function! s:get_last_cell_idx(table_row_info) abort
  return len(a:table_row_info.boundary_cols) - 2
endfunction

" GFM Spec 5. Container blocks {{{1
" 5.1 Block quotes {{{2
" feat: block quote continuation {{{3
" local options {{{4
setlocal comments+=n:>

" feat: block quote insertion (normal/visual mode) {{{3
" s:md_block_quote_insert() {{{4
function! s:md_block_quote_insert() range abort
  for l:lnum in range(a:firstline, a:lastline)
    call setline(l:lnum, '> ' . getline(l:lnum))
  endfor
endfunction

nnoremap <silent> <Plug>(mda-quote-insert) :<C-u>call <SID>md_block_quote_insert()<CR>
xnoremap <silent> <Plug>(mda-quote-insert) :call <SID>md_block_quote_insert()<CR>

" feat: block quote formatting (normal/visual mode) {{{3
" s:md_block_quote_format() {{{4
function! s:md_block_quote_format() range abort
  for l:lnum in range(a:firstline, a:lastline)
    let l:line = getline(l:lnum)

    if l:line =~# '^ \{4}'
      continue
    endif

    let l:match = matchlist(l:line, '^ \{0,3}\(\(>[ \t]*\)*>[ \t]\?\)\(.*\)$')

    if empty(l:match)
      continue
    endif

    let l:quote_markers = l:match[1]
    let l:text = l:match[3]

    if l:quote_markers !~# '>'
      continue
    endif

    let l:quote_count = count(l:quote_markers, '>')
    let l:markers = join(repeat(['>'], l:quote_count), ' ')

    call setline(l:lnum, l:markers . ' ' . l:text)
  endfor
endfunction

nnoremap <silent> <Plug>(mda-quote-format) :<C-u>call <SID>md_block_quote_format()<CR>
xnoremap <silent> <Plug>(mda-quote-format) :<C-u>'<,'>call <SID>md_block_quote_format()<CR>

" feat: block quote unwrapping (normal/visual mode) {{{3
" s:md_block_quote_unwrap() {{{4
function! s:md_block_quote_unwrap() range abort
  call s:remove_block_quote_markers(0, a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-quote-unwrap) :<C-u>call <SID>md_block_quote_unwrap()<CR>
xnoremap <silent> <Plug>(mda-quote-unwrap) :<C-u>'<,'>call <SID>md_block_quote_unwrap()<CR>

" s:remove_block_quote_markers() {{{4
function! s:remove_block_quote_markers(delete_all, start_lnum, end_lnum) abort
  for l:lnum in range(a:start_lnum, a:end_lnum)
    let l:line = getline(l:lnum)
    let l:match = matchlist(l:line, '^\( \{0,3}\)>[ \t]\?')

    if empty(l:match)
      continue
    endif

    let l:removal_len = strlen(l:match[0])

    if a:delete_all
      let l:match = matchlist(l:line, '^\( \{0,3}\)\(>[ \t]*\)*>[ \t]\?')
      let l:removal_len = strlen(l:match[0])
    endif

    call setline(l:lnum, strpart(l:line, l:removal_len))
  endfor
endfunction

" feat: block quote deletion (normal/visual mode) {{{3
" s:md_block_quote_delete() {{{4
function! s:md_block_quote_delete() range abort
  call s:remove_block_quote_markers(1, a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-quote-delete) :<C-u>call <SID>md_block_quote_delete()<CR>
xnoremap <silent> <Plug>(mda-quote-delete) :<C-u>'<,'>call <SID>md_block_quote_delete()<CR>

" 5.2 List items {{{2
" feat: bullet list items continuation {{{3
" local options {{{4
setlocal comments+=b:*,b:-,b:+

" feat: bullet list items insertion (normal/visual mode) {{{3
" constants {{{4
let s:RECURSIVE = 'recursive'

" s:md_bullet_list_insert_items() {{{4
function! s:md_bullet_list_insert_items(mode, recursion) range abort
  call s:insert_list_items(
        \ a:firstline,
        \ a:lastline,
        \ '- ',
        \ a:mode ==# s:VISUAL_MODE,
        \ a:recursion ==# s:RECURSIVE)
endfunction

nnoremap <silent> <Plug>(mda-bullet-insert) :<C-u>call <SID>md_bullet_list_insert_items('normal', 'non_recursive')<CR>
xnoremap <silent> <Plug>(mda-bullet-insert) :<C-u>'<,'>call <SID>md_bullet_list_insert_items('visual', 'non_recursive')<CR>
xnoremap <silent> <Plug>(mda-bullet-insert-recursive) :<C-u>'<,'>call <SID>md_bullet_list_insert_items('visual', 'recursive')<CR>

" s:insert_list_items() {{{4
function! s:insert_list_items(start_lnum, end_lnum, marker, visual_mode, recursive) abort
  let l:cursor_pos = getpos('.')
  let l:new_cursor_col = -1
  let l:base_indent = -1
  let l:base_indent_str = ''

  for l:lnum in range(a:start_lnum, a:end_lnum)
    let l:line = getline(l:lnum)

    " Skip blank lines.
    if l:line =~# '^\s*$'
      continue
    endif

    if a:visual_mode
      if a:recursive
        let l:indent = matchstr(l:line, '^\s*')
      else
        " Get the indentation of the first non-blank line.
        if l:base_indent < 0
          let l:base_indent = indent(l:lnum)
          let l:base_indent_str = matchstr(l:line, '^\s*')
        endif

        let l:indent = indent(l:lnum)

        " Stop when reaching a shallower indentation level.
        if l:indent < l:base_indent
          break
        endif

        " Skip lines with deeper indentation.
        if l:base_indent < l:indent
          continue
        endif

        let l:indent = l:base_indent_str
      endif
    else
      let l:indent = matchstr(l:line, '^\s*')

      if 1 < l:lnum && indent(l:lnum) <= indent(s:prev(l:lnum))
        let l:indent = s:get_previous_list_item_indent(l:lnum)
      endif
    endif

    if a:marker ==# '- [ ] '
      " Skip existing task list items and ordered list items.
      if l:line =~# '^\s*[-*+]\s\+\[[ xX]\]\%(\s\|$\)'
            \ || l:line =~# '^\s*\d\+[.)]\%(\s\|$\)'
        continue
      endif

      " Remove leading indentation and an existing bullet list marker.
      let l:text = substitute(l:line, '^\s*\%([-*+]\s\+\)\?', '', '')
    else
      " Skip existing list markers.
      if l:line =~# '^\s*\%([-*+]\s\+\|\d\+[.)]\s*\)'
        continue
      endif

      let l:text = substitute(l:line, '^\s*', '', '')
    endif

    let l:new_line = l:indent . a:marker . l:text

    let l:old_prefix_len = strlen(l:line) - strlen(l:text)
    let l:new_prefix_len = strlen(l:indent . a:marker)

    let l:new_cursor_col = a:visual_mode
          \ ? s:to_col(l:new_prefix_len)
          \ : l:new_prefix_len + l:cursor_pos[2] - l:old_prefix_len
    let l:new_cursor_lnum = l:lnum

    call setline(l:lnum, l:new_line)
  endfor

  if 0 < l:new_cursor_col
    call cursor(l:new_cursor_lnum, l:new_cursor_col)
  endif
endfunction

" s:get_previous_list_item_indent() {{{4
function! s:get_previous_list_item_indent(lnum) abort
  let l:target_indent = indent(a:lnum)

  for l:lnum in reverse(range(1, s:prev(a:lnum)))
    let l:line = getline(l:lnum)

    if l:line =~# '^\s*$'
      break
    endif

    if l:line =~# '^\s*[-*+]\s\+'
          \ || l:line =~# '^\s*\d\+[.)]\s\+'
      if indent(l:lnum) <= l:target_indent
        return matchstr(l:line, '^\s*')
      endif
    endif
  endfor

  return matchstr(getline(a:lnum), '^\s*')
endfunction

" feat: bullet list items formatting (normal/visual mode) {{{3
" s:md_bullet_list_format_markers() {{{4
function! s:md_bullet_list_format_markers(format) range abort
  let l:indent_group_markers = {}

  for l:lnum in range(a:firstline, a:lastline)
    let l:line = getline(l:lnum)
    let l:match = matchlist(l:line, '^\(\s*\)\([*+-]\)\s\+')

    if !empty(l:match)
      let l:marker = l:match[2]
      let l:indent = indent(l:lnum)
      let l:indent_key = string(l:indent)

      let l:indent_group_markers = s:update_indent_group_marker(
            \ l:indent_group_markers,
            \ l:indent,
            \ a:format ==# 'dash' ? '-' : l:marker)

      let l:new_marker = l:indent_group_markers[l:indent_key]

      if l:marker !=# l:new_marker
        call setline(
              \ l:lnum,
              \ substitute(
              \   l:line,
              \   '^\(\s*\)[*+-]',
              \   '\1' . l:new_marker,
              \   ''))
      endif
    endif
  endfor
endfunction

nnoremap <silent> <Plug>(mda-bullet-format-dash) :<C-u>call <SID>md_bullet_list_format_markers('dash')<CR>
xnoremap <silent> <Plug>(mda-bullet-format) :<C-u>'<,'>call <SID>md_bullet_list_format_markers('same_as_first_item')<CR>
xnoremap <silent> <Plug>(mda-bullet-format-dash) :<C-u>'<,'>call <SID>md_bullet_list_format_markers('dash')<CR>

" s:update_indent_group_marker() {{{4
function! s:update_indent_group_marker(indent_group_markers, indent, marker) abort
  let l:indent_key = string(a:indent)

  " Reset markers for deeper indentation levels.
  for l:existing_indent_key in keys(a:indent_group_markers)
    if a:indent < str2nr(l:existing_indent_key)
      call remove(a:indent_group_markers, l:existing_indent_key)
    endif
  endfor

  " Initialize the marker for the current group.
  if !has_key(a:indent_group_markers, l:indent_key)
    let a:indent_group_markers[l:indent_key] = a:marker
  endif

  return a:indent_group_markers
endfunction

" feat: bullet list items deletion (normal/visual mode) {{{3
" constants {{{4
let s:UNWRAP_PARTIAL = 0
let s:UNWRAP_ALL = 1

" s:md_bullet_list_delete_items() {{{4
function! s:md_bullet_list_delete_items() range abort
  call s:unwrap_list_markers('bullet', s:UNWRAP_ALL, a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-bullet-delete) :<C-u>call <SID>md_bullet_list_delete_items()<CR>
xnoremap <silent> <Plug>(mda-bullet-delete) :<C-u>'<,'>call <SID>md_bullet_list_delete_items()<CR>

" s:unwrap_list_markers() {{{4
function! s:unwrap_list_markers(list_type, unwrap_all, start_lnum, end_lnum) abort
  let l:marker_patterns = {
        \ 'bullet': '^\(\s*\)[-*+]\s\+',
        \ 'ordered': '^\(\s*\)\d\+[.)]\s\+',
        \ 'task': '^\(\s*\)\([-*+]\s\+\)\(\[[ xX]\]\s\+\)',
        \ }

  let l:cursor_pos = getpos('.')
  let l:new_cursor_col = -1

  for l:lnum in range(a:start_lnum, a:end_lnum)
    let l:line = getline(l:lnum)
    let l:match = matchlist(l:line, l:marker_patterns[a:list_type])

    if empty(l:match)
      continue
    endif

    let l:indent_str = l:match[1]
    let l:prefix = l:indent_str
    let l:text = strpart(l:line, strlen(l:match[0]))

    if a:list_type ==# 'bullet'
          \ && l:text =~# '^\[[ xX]\]\%([ \t]\|$\)'
      continue
    endif

    if a:list_type ==# 'task' && !a:unwrap_all
      let l:prefix .= l:match[2]
    endif

    let l:new_cursor_col = a:start_lnum == a:end_lnum
          \ ? l:cursor_pos[2] - strlen(l:match[0]) + strlen(l:prefix)
          \ : s:to_col(strlen(l:prefix))
    let l:new_cursor_lnum = l:lnum

    call setline(l:lnum, l:prefix . l:text)
  endfor

  if 0 < l:new_cursor_col
    call cursor(l:new_cursor_lnum, l:new_cursor_col)
  endif
endfunction

" feat: ordered list items continuation {{{3
" s:md_list_item_continue() {{{4
function! s:md_list_item_continue(relative_to) abort
  if a:relative_to ==# 'prev'
    let l:target_lnum = s:prev(line('.'))
    let l:number_offset = 1
  else
    let l:target_lnum = s:next(line('.'))
    let l:number_offset = -1
  endif

  let l:result = s:continue_ordered_list_item(l:target_lnum, l:number_offset)
  let l:result .= s:continue_task_list_item(l:target_lnum)
  return l:result
endfunction

inoremap <expr> <Plug>(mda-list-continue-prev) "\<CR>\<C-r>=<SID>md_list_item_continue('prev')<CR>"
nnoremap <expr> <Plug>(mda-list-continue-prev) "o\<C-r>=<SID>md_list_item_continue('prev')<CR>"
nnoremap <expr> <Plug>(mda-list-continue-next) "O\<C-r>=<SID>md_list_item_continue('next')<CR>"

" s:continue_ordered_list_item() {{{4
function! s:continue_ordered_list_item(lnum, offset) abort
  let l:line = getline(a:lnum)
  let l:match = matchlist(l:line, '^\s*\(\d\+\)\([.)]\)\s\+')

  if empty(l:match)
    return ''
  endif

  return max([1, str2nr(l:match[1]) + a:offset]) . l:match[2] . ' '
endfunction

" feat: ordered list items insertion (normal/visual mode) {{{3
" s:md_ordered_list_insert_items() {{{4
function! s:md_ordered_list_insert_items(mode, recursion) range abort
  call s:insert_list_items(
        \ a:firstline,
        \ a:lastline,
        \ '1. ',
        \ a:mode ==# s:VISUAL_MODE,
        \ a:recursion ==# s:RECURSIVE)

  call s:renumber_ordered_list_items('start_from_one', a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-ordered-insert) :<C-u>call <SID>md_ordered_list_insert_items('normal', 'non_recursive')<CR>
xnoremap <silent> <Plug>(mda-ordered-insert) :<C-u>'<,'>call <SID>md_ordered_list_insert_items('visual', 'non_recursive')<CR>
xnoremap <silent> <Plug>(mda-ordered-insert-recursive) :<C-u>'<,'>call <SID>md_ordered_list_insert_items('visual', 'recursive')<CR>

" s:renumber_ordered_list_items() {{{4
function! s:renumber_ordered_list_items(start_type, start_lnum, end_lnum) abort
  let l:cursor_pos = getpos('.')
  let l:new_cursor_col = -1

  let l:ordered_list_counters = {}

  for l:lnum in range(a:start_lnum, a:end_lnum)
    let l:line = getline(l:lnum)
    let l:match = matchlist(l:line, '^\(\s*\)\(\d\+\)\([.)]\)\s*')

    if !empty(l:match)
      let l:indent_str = l:match[1]
      let l:number = l:match[2]
      let l:delimiter = l:match[3]
      let l:list_marker = l:match[0]

      let l:indent = indent(l:lnum)
      let l:indent_key = string(l:indent)

      " Reset counters for deeper indentation levels.
      for l:existing_indent_key in keys(l:ordered_list_counters)
        if l:indent < str2nr(l:existing_indent_key)
          call remove(l:ordered_list_counters, l:existing_indent_key)
        endif
      endfor

      " Initialize or increment the counter for the current level.
      if has_key(l:ordered_list_counters, l:indent_key)
        let l:ordered_list_counters[l:indent_key] += 1
      else
        let l:ordered_list_counters[l:indent_key] =
              \ l:lnum == a:start_lnum && a:start_type ==# 'start_from_one'
              \ ? 1
              \ : (0 < l:indent ? 1 : str2nr(l:number))
      endif

      let l:new_list_marker =
            \ l:indent_str . l:ordered_list_counters[l:indent_key] . l:delimiter . ' '
      let l:new_line = l:new_list_marker . strpart(l:line, strlen(l:list_marker))

      let l:new_cursor_col = s:to_col(strlen(l:new_list_marker))
      let l:new_cursor_lnum = l:lnum

      call setline(l:lnum, l:new_line)
    endif
  endfor

  if 0 < l:new_cursor_col
    call cursor(l:new_cursor_lnum, l:new_cursor_col)
  endif
endfunction

" feat: ordered list items formatting (normal/visual mode) {{{3
" s:md_ordered_list_format_delimiters() {{{4
function! s:md_ordered_list_format_delimiters(format) range abort
  let l:indent_group_delimiters = {}

  for l:lnum in range(a:firstline, a:lastline)
    let l:line = getline(l:lnum)
    let l:match = matchlist(l:line, '^\(\s*\)\(\d\+\)\([.)]\)\s*')

    if !empty(l:match)
      let l:indent_str = l:match[1]
      let l:number = l:match[2]
      let l:delimiter = l:match[3]
      let l:list_marker = l:match[0]

      let l:indent = indent(l:lnum)
      let l:indent_key = string(l:indent)

      let l:indent_group_delimiters = s:update_indent_group_marker(
            \ l:indent_group_delimiters,
            \ l:indent,
            \ a:format ==# 'dot' ? '.' : l:delimiter)

      let l:new_delimiter = l:indent_group_delimiters[l:indent_key]

      if l:delimiter !=# l:new_delimiter
        call setline(
              \ l:lnum,
              \ l:indent_str . l:number . l:new_delimiter . ' ' .
              \ strpart(l:line, strlen(l:list_marker))
              \ )
      endif
    endif
  endfor
endfunction

nnoremap <silent> <Plug>(mda-ordered-format-dot) :<C-u>call <SID>md_ordered_list_format_delimiters('dot')<CR>
xnoremap <silent> <Plug>(mda-ordered-format) :<C-u>'<,'>call <SID>md_ordered_list_format_delimiters('same_as_first_item')<CR>
xnoremap <silent> <Plug>(mda-ordered-format-dot) :<C-u>'<,'>call <SID>md_ordered_list_format_delimiters('dot')<CR>

" feat: ordered list items renumbering (visual mode) {{{3
" s:md_ordered_list_renumber_items() {{{4
function! s:md_ordered_list_renumber_items(start_type) range abort
  call s:renumber_ordered_list_items(
        \ a:start_type, a:firstline, a:lastline
        \ )
endfunction

xnoremap <silent> <Plug>(mda-ordered-renumber-keep) :<C-u>'<,'>call <SID>md_ordered_list_renumber_items('keep_first_number')<CR>
xnoremap <silent> <Plug>(mda-ordered-renumber-one) :<C-u>'<,'>call <SID>md_ordered_list_renumber_items('start_from_one')<CR>

" feat: ordered list items deletion (normal/visual mode) {{{3
" s:md_ordered_list_delete_items() {{{4
function! s:md_ordered_list_delete_items() range abort
  call s:unwrap_list_markers('ordered', s:UNWRAP_ALL, a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-ordered-delete) :<C-u>call <SID>md_ordered_list_delete_items()<CR>
xnoremap <silent> <Plug>(mda-ordered-delete) :<C-u>'<,'>call <SID>md_ordered_list_delete_items()<CR>

" feat: line wrapping {{{3
" s:md_format_line_wrapping() {{{4
function! s:md_format_line_wrapping() abort
  if mode(1) =~# '^i'
    return s:format_line_wrapping_in_insert_mode()
  endif

  return s:format_line_wrapping_in_normal_or_visual_mode()
endfunction

setlocal formatexpr=<SID>md_format_line_wrapping()

" s:format_line_wrapping_in_insert_mode() {{{4
function! s:format_line_wrapping_in_insert_mode() abort
  let l:line = getline(v:lnum)

  " Split the line at the cursor position.
  let l:prefix = strpart(l:line, 0, s:prev(col('.')))
  let l:suffix = strpart(l:line, s:to_byte_idx(col('.')))

  let l:match = matchlist(
        \ l:prefix,
        \ '^\(\s*\)\([-*+]\s\+\(\[[ xX]\]\s\+\)\?\)\(.*\)$')

  if empty(l:match)
    return 1
  endif

  let l:indent = l:match[1]
  let l:marker = l:match[2]
  let l:text = l:match[4]
  let l:continuation_indent =
        \ l:indent . repeat(' ', strdisplaywidth(l:marker))

  " Calculate the available text width.
  let l:textwidth = max([
        \ 1,
        \ &l:textwidth - strdisplaywidth(l:indent . l:marker)
        \ ])

  " Calculate the display width before the cursor.
  let l:prefix_width = strdisplaywidth(l:prefix)

  " Do not wrap while inserting consecutive whitespace.
  if v:char =~# '^[ \t]$'
    return 0
  endif

  " Determine the wrapping position.
  if &l:textwidth < l:prefix_width
    let l:break_byte_idx = strlen(l:text)
  elseif strdisplaywidth(v:char) == 2
    let l:break_byte_idx = strlen(l:text)
  elseif !empty(l:text)
        \ && strdisplaywidth(strcharpart(
        \ l:text, strchars(l:text) - 1, 1)) == 2
    let l:break_byte_idx = strlen(l:text)
  else
    " Find the last word boundary and double-width character.
    let l:word_boundary = -1
    let l:double_width_boundary = -1
    let l:width = 0

    for l:i in range(strchars(l:text))
      let l:char = strcharpart(l:text, l:i, 1)
      let l:char_width = strdisplaywidth(l:char, l:width)

      if l:textwidth < l:width + l:char_width
        break
      endif

      if l:char =~# '^[ \t]$'
        let l:word_boundary =
              \ strlen(strcharpart(l:text, 0, l:i))
      endif

      if l:char_width == 2
        let l:double_width_boundary =
              \ strlen(strcharpart(l:text, 0, s:next(l:i)))
      endif

      let l:width += l:char_width
    endfor

    let l:break_byte_idx = max([
          \ l:word_boundary,
          \ l:double_width_boundary
          \ ])

    if l:break_byte_idx < 0
      return 0
    endif
  endif

  " Build the continuation line.
  let l:first_line = strpart(l:text, 0, l:break_byte_idx)
  let l:second_line = strpart(l:text, l:break_byte_idx) . l:suffix

  " Remove trailing whitespace from the first line.
  let l:first_line = substitute(l:first_line, '[ \t]\+$', '', '')

  " Remove leading whitespace from the continuation line.
  let l:second_line = substitute(l:second_line, '^[ \t]\+', '', '')

  " Replace the current line and insert the continuation line.
  call setline(v:lnum, l:indent . l:marker . l:first_line)
  call append(v:lnum, l:continuation_indent . l:second_line)

  " Restore the cursor position on the continuation line.
  let l:cursor_offset_col = strdisplaywidth(strpart(l:text, s:next(l:break_byte_idx)))
  let l:cursor_col = s:next(strdisplaywidth(l:continuation_indent) + l:cursor_offset_col)

  call cursor(s:next(v:lnum), l:cursor_col)

  return 0
endfunction

" s:format_line_wrapping_in_normal_or_visual_mode() {{{4
function! s:format_line_wrapping_in_normal_or_visual_mode()
  let l:start_lnum = v:lnum
  let l:end_lnum = l:start_lnum + v:count - 1
  let l:lines = getline(l:start_lnum, l:end_lnum)
  let l:format_blocks = []
  let l:line_idx = 0

  " Group lines into formatting blocks.
  while l:line_idx < len(l:lines)
    if s:is_blank_line(l:lines[l:line_idx])
      let l:line_idx += 1
      continue
    endif

    let l:block_start_idx = l:line_idx
    let l:is_list_item = l:lines[l:line_idx]
          \ =~# '^\s*[-*+]\s\+\%(\[[ xX]\]\s\+\)\?'

    " Find the end of the current block.
    let l:line_idx += 1
    while l:line_idx < len(l:lines)
      if s:is_blank_line(l:lines[l:line_idx])
        break
      endif

      if l:lines[l:line_idx] =~# '^\s*[-*+]\s\+\%(\[[ xX]\]\s\+\)\?'
        break
      endif

      let l:line_idx += 1
    endwhile

    call add(l:format_blocks, {
          \ 'start_lnum': l:start_lnum + l:block_start_idx,
          \ 'end_lnum': l:start_lnum + s:prev(l:line_idx),
          \ 'is_list_item': l:is_list_item
          \ })
  endwhile

  " Record the original range before formatting.
  let l:buffer_line_count = line('$')
  let l:last_block_end_lnum = empty(l:format_blocks)
        \ ? 0
        \ : l:format_blocks[-1].end_lnum

  " Format blocks from bottom to top.
  for l:block in reverse(l:format_blocks)
    if l:block.is_list_item
      call s:format_list_item_wrapping(
            \ l:block.start_lnum, l:block.end_lnum)
    else
      call s:format_text_wrapping(
            \ l:block.start_lnum, l:block.end_lnum)
    endif
  endfor

  " Restore cursor position to the last formatted line.
  if 0 < l:last_block_end_lnum
    let l:formatted_end_lnum =
          \ l:last_block_end_lnum + (line('$') - l:buffer_line_count)

    call cursor(l:formatted_end_lnum, 1)
    normal! ^
  endif

  return 0
endfunction

" s:is_blank_line() {{{4
function! s:is_blank_line(line) abort
  return a:line =~# '^\s*$'
endfunction

" s:format_list_item_wrapping() {{{4
function! s:format_list_item_wrapping(start_lnum, end_lnum) abort
  let l:lines = getline(a:start_lnum, a:end_lnum)
  let l:match = matchlist(
        \ l:lines[0],
        \ '^\(\s*\)\([-*+]\s\+\(\[[ xX]\]\s\+\)\?\)\(.*\)$')

  if empty(l:match)
    return
  endif

  let l:indent = l:match[1]
  let l:marker = l:match[2]
  let l:continuation_indent =
        \ l:indent . repeat(' ', strdisplaywidth(l:marker))

  " Remove the list marker and indentation.
  let l:lines[0] = l:match[4]

  for l:i in range(1, len(l:lines) - 1)
    let l:lines[l:i] = substitute(
          \ l:lines[l:i],
          \ '^' . escape(l:continuation_indent, '\'),
          \ '', '')
  endfor

  call setline(a:start_lnum, l:lines)

  " Temporarily disable formatexpr and adjust textwidth.
  let l:formatexpr = &l:formatexpr
  let l:textwidth = &l:textwidth

  if 0 < l:textwidth
    let &l:textwidth = max([
          \ 1,
          \ l:textwidth
          \ - strdisplaywidth(l:indent . l:marker)
          \ ])
  endif

  setlocal formatexpr=

  " Record the total buffer line count before formatting.
  let l:buffer_line_count = line('$')

  try
    " Run the default formatting on the current item.
    call cursor(a:start_lnum, 1)

    if a:start_lnum < a:end_lnum
      execute 'normal! V' . (a:end_lnum - a:start_lnum) . 'jgq'
    else
      normal! Vgq
    endif
  finally
    let &l:formatexpr = l:formatexpr
    let &l:textwidth = l:textwidth
  endtry

  " Calculate the formatted range.
  let l:formatted_end_lnum =
        \ a:end_lnum + (line('$') - l:buffer_line_count)

  " Restore the list marker and indentation.
  let l:lines = getline(a:start_lnum, l:formatted_end_lnum)

  let l:lines[0] = l:indent . l:marker . l:lines[0]
  for l:i in range(1, len(l:lines) - 1)
    let l:lines[l:i] = l:continuation_indent . l:lines[l:i]
  endfor

  call setline(a:start_lnum, l:lines)
endfunction

" s:format_text_wrapping() {{{4
function! s:format_text_wrapping(start_lnum, end_lnum) abort
  let l:formatexpr = &l:formatexpr

  setlocal formatexpr=

  try
    call cursor(a:start_lnum, 1)

    if a:start_lnum < a:end_lnum
      execute 'normal! V' . (a:end_lnum - a:start_lnum) . 'jgq'
    else
      normal! Vgq
    endif
  finally
    let &l:formatexpr = l:formatexpr
  endtry
endfunction

" 5.3 Task list items (extension) {{{2
" feat: task list items continuation {{{3
" s:continue_task_list_item() {{{4
function! s:continue_task_list_item(lnum) abort
  let l:line = getline(a:lnum)

  if l:line !~# '^\s*[-*+]\s\+\[[ x]\]'
    return ''
  endif

  return '[ ] '
endfunction

" feat: task list items insertion (normal/visual mode) {{{3
" s:md_task_list_insert_items() {{{4
function! s:md_task_list_insert_items(mode, recursion) range abort
  call s:insert_list_items(
        \ a:firstline,
        \ a:lastline,
        \ '- [ ] ',
        \ a:mode ==# s:VISUAL_MODE,
        \ a:recursion ==# s:RECURSIVE)
endfunction

nnoremap <silent> <Plug>(mda-task-insert) :<C-u>call <SID>md_task_list_insert_items('normal', 'non_recursive')<CR>
xnoremap <silent> <Plug>(mda-task-insert) :<C-u>'<,'>call <SID>md_task_list_insert_items('visual', 'non_recursive')<CR>
xnoremap <silent> <Plug>(mda-task-insert-recursive) :<C-u>'<,'>call <SID>md_task_list_insert_items('visual', 'recursive')<CR>

" feat: task list items state setting (normal/visual mode) {{{3
" s:md_task_list_set_items_state() {{{4
function! s:md_task_list_set_items_state(task_state) range abort
  let l:mark = a:task_state ==# 'done' ? 'x' : ' '
  let l:new_cursor_lnum = -1

  for l:lnum in range(a:firstline, a:lastline)
    let l:line = getline(l:lnum)
    let l:new_line = s:set_task_list_item_state(l:line, l:mark)

    if match(l:new_line, '^\s*[-*+]\s\+\[[ xX]\]\s\+') == 0
      let l:new_cursor_lnum = l:lnum
    endif

    call setline(l:lnum, l:new_line)
  endfor

  if 0 < l:new_cursor_lnum && a:firstline != a:lastline
    call cursor(l:new_cursor_lnum, 1)
  endif
endfunction

nnoremap <silent> <Plug>(mda-task-done) :<C-u>call <SID>md_task_list_set_items_state('done')<CR>
xnoremap <silent> <Plug>(mda-task-done) :<C-u>'<,'>call <SID>md_task_list_set_items_state('done')<CR>
nnoremap <silent> <Plug>(mda-task-undone) :<C-u>call <SID>md_task_list_set_items_state('not_done')<CR>
xnoremap <silent> <Plug>(mda-task-undone) :<C-u>'<,'>call <SID>md_task_list_set_items_state('not_done')<CR>

" s:set_task_list_item_state() {{{4
function! s:set_task_list_item_state(line, mark) abort
  if a:line =~# '^\s*[-*+]\s*\[[ xX]\]'
    return substitute(
          \ a:line,
          \ '^\(\s*[-*+]\s*\)\[[ xX]\]',
          \ '\1[' . a:mark . ']',
          \ '')
  endif

  return a:line
endfunction

" feat: task list items state toggling (normal/visual mode) {{{3
" s:md_task_list_toggle_items_state() {{{4
function! s:md_task_list_toggle_items_state() range abort
  let l:new_cursor_lnum = -1

  for l:lnum in range(a:firstline, a:lastline)
    let l:line = getline(l:lnum)
    let l:mark = l:line =~# '^\s*[-*+]\s\+\[ \]' ? 'x' : ' '

    let l:new_line = s:set_task_list_item_state(l:line, l:mark)

    if match(l:new_line, '^\s*[-*+]\s\+\[[ xX]\]\s\+') == 0
      let l:new_cursor_lnum = l:lnum
    endif

    call setline(l:lnum, l:new_line)
  endfor

  if 0 < l:new_cursor_lnum && a:firstline != a:lastline
    call cursor(l:new_cursor_lnum, 1)
  endif
endfunction

nnoremap <Plug>(mda-task-toggle) :<C-u>call <SID>md_task_list_toggle_items_state()<CR>
xnoremap <Plug>(mda-task-toggle) :<C-u>'<,'>call <SID>md_task_list_toggle_items_state()<CR>

" feat: task list items sorting (non-recursive) (normal mode) {{{3
" s:md_task_list_sort_items() {{{4
function! s:md_task_list_sort_items(recursion) abort
  let l:lnum = line('.')
  let l:line = getline(l:lnum)
  let l:list_item_info = s:get_list_item_info(l:line)

  " Do nothing unless the cursor is on a task list item.
  if empty(l:list_item_info) || !l:list_item_info.is_task
    return
  endif

  let l:range = s:get_sibling_task_list_trees_range(l:lnum)
  let l:start_lnum = l:range[0]
  let l:end_lnum = l:range[1]

  let l:items = s:get_list_items(l:start_lnum, l:end_lnum)

  " Find the selected task list item.
  let l:selected_idx = -1

  for l:i in range(len(l:items))
    if l:items[l:i].start_lnum <= l:lnum && l:lnum <= l:items[l:i].end_lnum
      let l:selected_idx = l:i
      break
    endif
  endfor

  if l:selected_idx < 0
    return
  endif

  " Find the task list group containing the selected item.
  let l:first_idx = l:selected_idx
  let l:last_idx = l:selected_idx

  while 0 < l:first_idx
        \ && l:items[s:prev(l:first_idx)].is_task
    let l:first_idx -= 1
  endwhile

  while l:last_idx < len(l:items) - 1
        \ && l:items[s:next(l:last_idx)].is_task
    let l:last_idx += 1
  endwhile

  let l:group_start = l:items[l:first_idx].start_lnum
  let l:group_end = l:items[l:last_idx].end_lnum

  call s:sort_task_list_groups(
        \ l:group_start,
        \ l:group_end,
        \ a:recursion ==# s:RECURSIVE)
endfunction

nnoremap <silent> <Plug>(mda-task-sort) :<C-u>call <SID>md_task_list_sort_items('non_recursive')<CR>

" s:get_list_item_info() {{{4
function! s:get_list_item_info(line) abort
  let l:list_item_match = matchlist(
        \ a:line,
        \ '^\(\s*\)\([-*+]\|\d\+[.)]\)\s\+')

  if empty(l:list_item_match)
    return {}
  endif

  let l:task_list_item_match = matchlist(
        \ a:line,
        \ '^\s*[-*+]\s\+\[\([ xX]\)\]\%(\s\|$\)')

  return {
        \ 'is_task': !empty(l:task_list_item_match),
        \ 'is_done': !empty(l:task_list_item_match) && l:task_list_item_match[1] =~# '[xX]'
        \ }
endfunction

" s:get_list_item_tree_end_lnum() {{{4
function! s:get_list_item_tree_end_lnum(start_lnum) abort
  let l:base_indent = indent(a:start_lnum)
  let l:end_lnum = line('$')
  let l:next_is_list_item = 0

  for l:lnum in range(s:next(a:start_lnum), line('$'))
    let l:line = getline(l:lnum)

    if s:is_blank_line(l:line)
      continue
    endif

    if indent(l:lnum) <= l:base_indent
      let l:end_lnum = s:prev(l:lnum)
      let l:next_is_list_item =
            \ !empty(s:get_list_item_info(l:line))
      break
    endif
  endfor

  if !l:next_is_list_item
    while a:start_lnum < l:end_lnum
          \ && s:is_blank_line(getline(l:end_lnum))
      let l:end_lnum -= 1
    endwhile
  endif

  return l:end_lnum
endfunction

" s:get_sibling_task_list_trees_range() {{{4
function! s:get_sibling_task_list_trees_range(lnum) abort
  let l:list_item_info = s:get_list_item_info(getline(a:lnum))

  if empty(l:list_item_info)
    return []
  endif

  let l:target_indent = indent(a:lnum)
  let l:start_lnum = 1
  let l:end_lnum = line('$')

  " Find the beginning of the list block.
  for l:lnum in reverse(range(1, a:lnum - 1))
    if s:is_task_list_tree_boundary(l:lnum, l:target_indent)
      let l:start_lnum = s:next(l:lnum)
      break
    endif
  endfor

  " Find the end of the list block.
  for l:lnum in range(s:next(a:lnum), line('$'))
    if s:is_task_list_tree_boundary(l:lnum, l:target_indent)
      let l:end_lnum = s:prev(l:lnum)
      break
    endif
  endfor

  return [l:start_lnum, l:end_lnum]
endfunction

" s:is_task_list_tree_boundary() {{{4
function! s:is_task_list_tree_boundary(lnum, target_indent) abort
  let l:line = getline(a:lnum)

  if s:is_blank_line(l:line)
    return 0
  endif

  let l:indent = indent(a:lnum)
  let l:list_item_info = s:get_list_item_info(l:line)

  if l:indent <= a:target_indent && empty(l:list_item_info)
    return 1
  elseif l:indent < a:target_indent && !empty(l:list_item_info)
    return 1
  endif

  return 0
endfunction

" s:get_list_items() {{{4
function! s:get_list_items(start_lnum, end_lnum) abort
  let l:items = []
  let l:target_indent = -1
  let l:lnum = a:start_lnum

  while l:lnum <= a:end_lnum
    let l:line = getline(l:lnum)
    let l:list_item_info = s:get_list_item_info(l:line)

    if l:target_indent < 0 && !s:is_blank_line(l:line)
      let l:target_indent = indent(l:lnum)
    endif

    if empty(l:list_item_info)
      let l:lnum += 1
      continue
    endif

    let l:indent = indent(l:lnum)

    if l:indent < l:target_indent
      break
    endif

    if l:target_indent < l:indent
      let l:lnum += 1
      continue
    endif

    let l:end_lnum = s:get_list_item_tree_end_lnum(l:lnum)

    call add(l:items, {
          \ 'start_lnum': l:lnum,
          \ 'end_lnum': l:end_lnum,
          \ 'is_task': l:list_item_info.is_task,
          \ 'is_done': l:list_item_info.is_done,
          \ 'lines': getline(l:lnum, l:end_lnum)
          \ })

    let l:lnum = s:next(l:end_lnum)
  endwhile

  return l:items
endfunction

" s:sort_task_list_groups() {{{4
function! s:sort_task_list_groups(
      \ start_lnum, end_lnum, recursive) abort

  let l:items = s:get_list_items(a:start_lnum, a:end_lnum)

  let l:task_group = []

  " Sort task items in independent groups.
  for l:item in l:items
    if l:item.is_task
      call add(l:task_group, l:item)
      continue
    endif

    if !empty(l:task_group)
      call s:sort_task_list_item_group(l:task_group)
      let l:task_group = []
    endif
  endfor

  if !empty(l:task_group)
    call s:sort_task_list_item_group(l:task_group)
  endif

  if !a:recursive
    return
  endif

  " Sort nested task lists recursively.
  let l:items = s:get_list_items(a:start_lnum, a:end_lnum)

  for l:item in l:items
    let l:parent_indent = indent(l:item.start_lnum)
    let l:child_indent = -1

    for l:lnum in range(s:next(l:item.start_lnum), l:item.end_lnum)

      let l:list_item_info = s:get_list_item_info(getline(l:lnum))

      if empty(l:list_item_info)
        continue
      endif

      let l:indent = indent(l:lnum)

      if l:parent_indent < l:indent
            \ && (l:child_indent < 0 || l:indent < l:child_indent)
        let l:child_indent = l:indent
      endif
    endfor

    if 0 <= l:child_indent
      call s:sort_task_list_groups(
            \ s:next(l:item.start_lnum),
            \ l:item.end_lnum,
            \ 1)
    endif
  endfor
endfunction

" s:sort_task_list_item_group() {{{4
function! s:sort_task_list_item_group(items) abort
  let l:items = sort(
        \ copy(a:items),
        \ function('s:compare_task_list_items'))

  let l:lines = []

  for l:item in l:items
    call extend(l:lines, l:item.lines)
  endfor

  call setline(a:items[0].start_lnum, l:lines)
endfunction

" s:compare_task_list_items() {{{4
function! s:compare_task_list_items(item1, item2) abort
  return a:item1.is_done - a:item2.is_done
endfunction

" feat: task list items sorting (recursive) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-task-sort-recursive) :<C-u>call <SID>md_task_list_sort_items('recursive')<CR>

" feat: task list items unwrapping (normal/visual mode) {{{3
" s:md_task_list_unwrap_items() {{{4
function! s:md_task_list_unwrap_items() range abort
  call s:unwrap_list_markers('task', s:UNWRAP_PARTIAL, a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-task-unwrap) :<C-u>call <SID>md_task_list_unwrap_items()<CR>
xnoremap <silent> <Plug>(mda-task-unwrap) :<C-u>'<,'>call <SID>md_task_list_unwrap_items()<CR>

" feat: task list items deletion (normal/visual mode) {{{3
" s:md_task_list_delete_items() {{{4
function! s:md_task_list_delete_items() range abort
  call s:unwrap_list_markers('task', s:UNWRAP_ALL, a:firstline, a:lastline)
endfunction

nnoremap <silent> <Plug>(mda-task-delete) :<C-u>call <SID>md_task_list_delete_items()<CR>
xnoremap <silent> <Plug>(mda-task-delete) :<C-u>'<,'>call <SID>md_task_list_delete_items()<CR>

" GFM Spec 6. Inlines {{{1
" 6.3 Code spans {{{2
" feat: code span wrapping (normal/visual mode) {{{3
" constants {{{4
let s:MD_CODE_SPAN = {
      \ 'start': '`',
      \ 'end': '`',
      \ }

" s:md_code_span_wrap_in_normal_mode() {{{4
function! s:md_code_span_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_CODE_SPAN)
endfunction

nnoremap <silent> <Plug>(mda-code-wrap) :<C-u>set operatorfunc=<SID>md_code_span_wrap_in_normal_mode<CR>g@

" s:md_code_span_wrap_in_visual_mode() {{{4
function! s:md_code_span_wrap_in_visual_mode() abort
  call s:wrap_text_in_visual_mode(s:MD_CODE_SPAN)
endfunction

xnoremap <silent> <Plug>(mda-code-wrap) :<C-u>call <SID>md_code_span_wrap_in_visual_mode()<CR>

" s:wrap_text_in_normal_mode() {{{4
function! s:wrap_text_in_normal_mode(type, wrapper, ...) abort
  let l:Insert_wrapper_func = a:0 > 0
        \ ? a:1
        \ : function('s:insert_wrapper')
  let l:start_pos = getpos("'[")
  let l:end_pos = getpos("']")

  if a:type ==# 'char'
    call s:wrap_text_char(l:start_pos, l:end_pos, a:wrapper, l:Insert_wrapper_func)
  elseif a:type ==# 'line'
    call s:wrap_text_line(l:start_pos, l:end_pos, a:wrapper, l:Insert_wrapper_func)
  elseif a:type ==# 'block'
    call s:wrap_text_block(l:start_pos, l:end_pos, a:wrapper, l:Insert_wrapper_func)
  endif
endfunction

" s:wrap_text_char() {{{4
function! s:wrap_text_char(start_pos, end_pos, wrapper, Insert_wrapper_func) abort
  let l:start_lnum = a:start_pos[1]
  let l:start_col = a:start_pos[2]
  let l:end_lnum = a:end_pos[1]
  let l:end_col = a:end_pos[2]

  let l:start_line = getline(l:start_lnum)
  let l:end_line = getline(l:end_lnum)

  " Get the byte length of the last character.
  let l:end_char = matchstr(strpart(l:end_line, s:to_byte_idx(l:end_col)), '^.')
  let l:end_byte_idx = s:to_byte_idx(l:end_col) + strlen(l:end_char)

  if l:start_lnum == l:end_lnum
    let l:new_line = call(a:Insert_wrapper_func, [
          \ l:start_line, s:to_byte_idx(l:start_col), l:end_byte_idx, a:wrapper, 'both'])

    call setline(l:start_lnum, l:new_line)
  else
    let l:new_lines = getline(l:start_lnum, l:end_lnum)

    let l:new_lines[0] = call(a:Insert_wrapper_func, [
          \ l:start_line, s:to_byte_idx(l:start_col), strlen(l:start_line), a:wrapper, 'start'])

    let l:new_lines[-1] = call(a:Insert_wrapper_func, [
          \ l:end_line, 0, l:end_byte_idx, a:wrapper, 'end'])

    call setline(l:start_lnum, l:new_lines)
  endif
endfunction

" s:insert_wrapper() {{{4
function! s:insert_wrapper(line, start_byte_idx, end_byte_idx, wrapper, mode) abort
  let l:prefix = strpart(a:line, 0, a:start_byte_idx)
  let l:middle = strpart(a:line, a:start_byte_idx, a:end_byte_idx - a:start_byte_idx)
  let l:suffix = strpart(a:line, a:end_byte_idx)

  if a:mode ==# 'start'
    return l:prefix . a:wrapper.start . l:middle . l:suffix
  elseif a:mode ==# 'end'
    return l:prefix . l:middle . a:wrapper.end . l:suffix
  elseif a:mode ==# 'both'
    return l:prefix . a:wrapper.start . l:middle . a:wrapper.end . l:suffix
  endif

  return a:line
endfunction

" s:wrap_text_line() {{{4
function! s:wrap_text_line(start_pos, end_pos, wrapper, Insert_wrapper_func) abort
  let l:start_lnum = a:start_pos[1]
  let l:end_lnum = a:end_pos[1]
  let l:lines = getline(l:start_lnum, l:end_lnum)

  let l:lines[0] = call(a:Insert_wrapper_func, [
        \ l:lines[0], 0, s:to_idx(strlen(l:lines[0])), a:wrapper, 'start'])
  let l:lines[-1] .= a:wrapper.end

  call setline(l:start_lnum, l:lines)
endfunction

" s:wrap_text_block() {{{4
function! s:wrap_text_block(start_pos, end_pos, wrapper, Insert_wrapper_func) abort
  let l:start_lnum = a:start_pos[1]
  let l:end_lnum = a:end_pos[1]

  let l:start_vcol = virtcol("'<")
  let l:end_vcol = virtcol("'>")

  if l:end_vcol < l:start_vcol
    let [l:start_vcol, l:end_vcol] = [l:end_vcol, l:start_vcol]
  endif

  let l:new_lines = getline(l:start_lnum, l:end_lnum)

  for l:line_idx in range(len(l:new_lines))
    let l:line = l:new_lines[l:line_idx]
    let l:line_lnum = l:start_lnum + l:line_idx

    let l:start_col = virtcol2col(0, l:line_lnum, l:start_vcol)
    let l:end_col = virtcol2col(0, l:line_lnum, l:end_vcol)

    if l:start_col == 0
      continue
    endif

    let l:last_char = matchstr(strpart(l:line, s:to_byte_idx(l:end_col)), '^.')
    let l:end_byte_idx = s:to_byte_idx(l:end_col) + strlen(l:last_char)

    let l:new_lines[l:line_idx] = call(a:Insert_wrapper_func, [
          \ l:line, s:to_byte_idx(l:start_col), l:end_byte_idx, a:wrapper, 'both'])
  endfor

  call setline(l:start_lnum, l:new_lines)
endfunction

" s:wrap_text_in_visual_mode() {{{4
function! s:wrap_text_in_visual_mode(wrapper, ...) abort
  let l:Insert_wrapper_func = a:0 > 0
        \ ? a:1
        \ : function('s:insert_wrapper')
  let l:start_pos = getpos("'<")
  let l:end_pos = getpos("'>")
  let l:mode = visualmode()

  if l:mode ==# "\<C-V>"
    call s:wrap_text_block(l:start_pos, l:end_pos, a:wrapper, l:Insert_wrapper_func)
  elseif l:mode ==# 'V'
    call s:wrap_text_line(l:start_pos, l:end_pos, a:wrapper, l:Insert_wrapper_func)
  else
    call s:wrap_text_char(l:start_pos, l:end_pos, a:wrapper, l:Insert_wrapper_func)
  endif
endfunction

" feat: code span unwrapping (normal mode) {{{3
" s:md_code_span_unwrap() {{{4
function! s:md_code_span_unwrap() abort
  call s:unwrap_wrappers([s:MD_CODE_SPAN])
endfunction

nnoremap <silent> <Plug>(mda-code-unwrap) :<C-u>call <SID>md_code_span_unwrap()<CR>

" s:unwrap_wrappers() {{{4
function! s:unwrap_wrappers(wrappers) abort
  let l:line = getline('.')
  let l:col = col('.')
  let l:nearest_start_byte_idx = -1
  let l:nearest_end_byte_idx = -1
  let l:nearest_wrapper = {}

  for l:wrapper in a:wrappers
    let l:start_byte_idx = strridx(strpart(l:line, 0, s:prev(l:col)), l:wrapper.start)
    let l:end_byte_idx = stridx(l:line, l:wrapper.end, s:to_byte_idx(l:col))

    if l:start_byte_idx < 0 || l:end_byte_idx < 0
      continue
    endif

    " Select the closest wrapper pair.
    if l:nearest_start_byte_idx < 0 ||  l:nearest_start_byte_idx < l:start_byte_idx
      let l:nearest_start_byte_idx = l:start_byte_idx
      let l:nearest_end_byte_idx = l:end_byte_idx
      let l:nearest_wrapper = l:wrapper
    endif
  endfor

  if l:nearest_start_byte_idx < 0
    return
  endif

  let l:new_line = strpart(l:line, 0, l:nearest_start_byte_idx)
        \ . strpart(
        \     l:line,
        \     l:nearest_start_byte_idx + strlen(l:nearest_wrapper.start),
        \     l:nearest_end_byte_idx - strlen(l:nearest_wrapper.start) - l:nearest_start_byte_idx)
        \ . strpart(l:line, l:nearest_end_byte_idx + strlen(l:nearest_wrapper.end))

  call setline('.', l:new_line)
endfunction

" 6.4 Emphasis and strong emphasis {{{2
" feat: bold text wrapping (normal/visual mode) {{{3
" constants {{{4
let s:MD_EMPHASIS_BOLD = {
      \ 'start': '**',
      \ 'end': '**',
      \ }

" s:md_bold_wrap_in_normal_mode() {{{4
function! s:md_bold_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_EMPHASIS_BOLD)
endfunction

nnoremap <silent> <Plug>(mda-bold-wrap) :<C-u>set operatorfunc=<SID>md_bold_wrap_in_normal_mode<CR>g@

" s:md_bold_wrap_in_visual_mode() {{{4
function! s:md_bold_wrap_in_visual_mode() abort
  call s:wrap_text_in_visual_mode(s:MD_EMPHASIS_BOLD)
endfunction

xnoremap <silent> <Plug>(mda-bold-wrap) :<C-u>call <SID>md_bold_wrap_in_visual_mode()<CR>

" feat: bold text unwrapping (normal mode) {{{3
" s:md_bold_unwrap() {{{4
function! s:md_bold_unwrap() abort
  call s:unwrap_wrappers([s:MD_EMPHASIS_BOLD])
endfunction

nnoremap <silent> <Plug>(mda-bold-unwrap) :<C-u>call <SID>md_bold_unwrap()<CR>

" feat: italic text wrapping (normal/visual mode) {{{3
" constants {{{4
let s:MD_EMPHASIS_ITALIC = {
      \ 'start': '_',
      \ 'end': '_',
      \ }

" s:md_italic_wrap_in_normal_mode() {{{4
function! s:md_italic_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_EMPHASIS_ITALIC)
endfunction

nnoremap <silent> <Plug>(mda-italic-wrap) :<C-u>set operatorfunc=<SID>md_italic_wrap_in_normal_mode<CR>g@

" s:md_italic_wrap_in_visual_mode() {{{4
function! s:md_italic_wrap_in_visual_mode() abort
  call s:wrap_text_in_visual_mode(s:MD_EMPHASIS_ITALIC)
endfunction

xnoremap <silent> <Plug>(mda-italic-wrap) :<C-u>call <SID>md_italic_wrap_in_visual_mode()<CR>

" feat: italic text unwrapping (normal mode) {{{3
" s:md_italic_unwrap() {{{4
function! s:md_italic_unwrap() abort
  call s:unwrap_wrappers([s:MD_EMPHASIS_ITALIC])
endfunction

nnoremap <silent> <Plug>(mda-italic-unwrap) :<C-u>call <SID>md_italic_unwrap()<CR>

" 6.5 Strikethrough {{{2
" feat: strikethrough text wrapping (normal/visual mode) {{{3
" constants {{{4
let s:MD_EMPHASIS_STRIKETHROUGH = {
      \ 'start': '~~',
      \ 'end': '~~',
      \ }

" s:md_strikethrough_wrap_in_normal_mode() {{{4
function! s:md_strikethrough_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_EMPHASIS_STRIKETHROUGH)
endfunction

nnoremap <silent> <Plug>(mda-strikethrough-wrap) :<C-u>set operatorfunc=<SID>md_strikethrough_wrap_in_normal_mode<CR>g@

" s:md_strikethrough_wrap_in_visual_mode() {{{4
function! s:md_strikethrough_wrap_in_visual_mode() abort
  call s:wrap_text_in_visual_mode(s:MD_EMPHASIS_STRIKETHROUGH)
endfunction

xnoremap <silent> <Plug>(mda-strikethrough-wrap) :<C-u>call <SID>md_strikethrough_wrap_in_visual_mode()<CR>

" feat: strikethrough text unwrapping (normal mode) {{{3
" s:md_strikethrough_unwrap() {{{4
function! s:md_strikethrough_unwrap() abort
  call s:unwrap_wrappers([s:MD_EMPHASIS_STRIKETHROUGH])
endfunction

nnoremap <silent> <Plug>(mda-strikethrough-unwrap) :<C-u>call <SID>md_strikethrough_unwrap()<CR>

" feat: nearest Markdown wrapper unwrapping (normal mode) {{{3
" constants {{{4
const s:MD_UNWRAP_WRAPPERS = [
      \ s:MD_EMPHASIS_BOLD,
      \ s:MD_EMPHASIS_ITALIC,
      \ s:MD_EMPHASIS_STRIKETHROUGH,
      \ s:MD_CODE_SPAN,
      \ ]

" s:md_wrapper_unwrap() {{{4
function! s:md_wrapper_unwrap() abort
  call s:unwrap_wrappers(s:MD_UNWRAP_WRAPPERS)
endfunction

nnoremap <silent> <Plug>(mda-wrapper-unwrap) :<C-u>call <SID>md_wrapper_unwrap()<CR>

" 6.6 Links {{{2
" feat: link insertion (clipboard, without title, before cursor) (normal mode) {{{3
" constants {{{4
let s:MD_LINK = 'link'
let s:MD_IMAGE = 'image'
let s:FROM_CLIPBOARD = 'clipboard'
let s:FROM_REGISTER = 'register'
let s:WITH_TITLE = 'with_title'
let s:NO_TITLE = 'no_title'
let s:AFTER_CURSOR = 'after_cursor'

" s:md_link_insert() {{{4
function! s:md_link_insert(source, title_option, cursor_position) abort
  let l:with_title = a:title_option ==# s:WITH_TITLE
  let l:after_cursor = a:cursor_position ==# s:AFTER_CURSOR

  call s:insert_link_from_source(a:source, l:with_title, l:after_cursor)
endfunction

nnoremap <silent> <Plug>(mda-link-clip-no-title-before) :<C-u>call <SID>md_link_insert('clipboard', 'without_title', 'before_cursor')<CR>

" s:insert_link_from_source() {{{4
function! s:insert_link_from_source(source, with_title, after_cursor) abort
  let l:destination = s:get_destination_from_source(a:source)
  let l:title = a:with_title && !empty(l:destination)
        \ ? s:get_url_title(l:destination)
        \ : ''

  let l:link = s:create_markdown_link(l:destination, l:title)
  call s:insert_text_at_cursor(l:link, a:after_cursor, strlen(l:title))
endfunction

" s:get_destination_from_source() {{{4
function! s:get_destination_from_source(source) abort
  if a:source ==# s:FROM_CLIPBOARD
    return s:get_clipboard_text()
  elseif a:source ==# s:FROM_REGISTER
    return s:get_register_text(v:register)
  else
    throw 'get_destination_from_source: unsupported source: ' . a:source
  endif
endfunction

" s:get_clipboard_text() {{{4
function! s:get_clipboard_text()
  if executable('wl-paste')
    let l:text = system('wl-paste --no-newline')
  elseif has('clipboard')
    let l:text = getreg('+')
  else
    return ''
  endif

  return trim(l:text)
endfunction

" s:get_register_text() {{{4
function! s:get_register_text(register) abort
  return trim(getreg(a:register))
endfunction

" s:get_url_title() {{{4
function! s:get_url_title(url)
  try
    let l:dom = webapi#html#parseURL(a:url)
    let l:title = l:dom.find('title')

    if empty(l:title)
      return ''
    endif

    return trim(l:title.value())
  catch
    echohl WarningMsg
    echomsg 'Failed to get page title: ' . v:exception
    echohl None
    return ''
  endtry
endfunction

" s:create_markdown_link() {{{4
function! s:create_markdown_link(destination, title) abort
  return '[' . a:title . '](' . a:destination . ')'
endfunction

" s:insert_text_at_cursor() {{{4
function! s:insert_text_at_cursor(text, after_cursor, cursor_offset) abort
  let l:line = getline('.')
  let l:col = col('.') + (a:after_cursor ? 1 : 0)

  call setline('.', s:insert_text_into_string(l:line, a:text, l:col))
  call cursor(line('.'), s:next(l:col + a:cursor_offset))
endfunction

" s:insert_text_into_string() {{{4
function! s:insert_text_into_string(string, text, col) abort
  return strpart(a:string, 0, s:prev(a:col))
        \ . a:text . strpart(a:string, s:to_byte_idx(a:col))
endfunction

" feat: link insertion (clipboard, without title, after cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-clip-no-title-after) :<C-u>call <SID>md_link_insert('clipboard', 'without_title', 'after_cursor')<CR>

" feat: link insertion (clipboard, with title, before cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-clip-title-before) :<C-u>call <SID>md_link_insert('clipboard', 'with_title', 'before_cursor')<CR>

" feat: link insertion (clipboard, with title, after cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-clip-title-after) :<C-u>call <SID>md_link_insert('clipboard', 'with_title', 'after_cursor')<CR>

" feat: link insertion (register, without title, before cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-reg-no-title-before) :<C-u>call <SID>md_link_insert('register', 'without_title', 'before_cursor')<CR>

" feat: link insertion (register, without title, after cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-reg-no-title-after) :<C-u>call <SID>md_link_insert('register', 'without_title', 'after_cursor')<CR>

" feat: link insertion (register, with title, before cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-reg-title-before) :<C-u>call <SID>md_link_insert('register', 'with_title', 'before_cursor')<CR>

" feat: link insertion (register, with title, after cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-reg-title-after) :<C-u>call <SID>md_link_insert('register', 'with_title', 'after_cursor')<CR>

" feat: link wrapping (normal mode) {{{3
" constants {{{4
let s:MD_LINK_MARKER = {
      \ 'start': '[](',
      \ 'end': ')',
      \ }

" s:md_link_wrap_in_normal_mode() {{{4
function! s:md_link_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_LINK_MARKER)
endfunction

nnoremap <silent> <Plug>(mda-link-wrap) :<C-u>set operatorfunc=<SID>md_link_wrap_in_normal_mode<CR>g@

" feat: link wrapping of destination under cursor (normal mode) {{{3
" s:md_link_wrap_destination_under_cursor() {{{4
function! s:md_link_wrap_destination_under_cursor(title_option) abort
  let l:with_title = a:title_option ==# s:WITH_TITLE

  let l:parts = s:split_line_at_destination_under_cursor()

  if empty(l:parts)
    return
  endif

  call s:replace_destination_with_link(
        \ l:with_title, line('.'), l:parts)
endfunction

nnoremap <silent> <Plug>(mda-link-wrap-auto) :<C-u>call <SID>md_link_wrap_destination_under_cursor('without_title')<CR>

" s:split_line_at_destination_under_cursor() {{{4
function! s:split_line_at_destination_under_cursor() abort
  let l:line = getline('.')
  let l:col = col('.')
  let l:search_start = 1
  let l:matches = s:find_destination(l:line, l:search_start, l:col)

  if empty(l:matches)
    return {}
  endif

  let l:end_byte_idx = l:matches[2]

  return {
        \ 'prefix': strpart(l:line, 0, l:matches[1]),
        \ 'url': l:matches[0],
        \ 'suffix': strpart(l:line, l:end_byte_idx),
        \ }
endfunction

" s:find_destination() {{{4
function! s:find_destination(text, start_col, cursor_col) abort
  let l:patterns = [
        \ '\vhttps?://[A-Za-z0-9._~:/?#\[\]@!$&''()*+,;=%-]+',
        \ '[^[:space:]<>()]\+',
        \ ]
  let l:best_match = []
  let l:best_start_col = 0

  for l:pattern in l:patterns
    let l:match = matchstrpos(a:text, l:pattern, s:to_idx(a:start_col))

    while l:match[1] >= 0
      let l:start_col = s:to_col(l:match[1])
      let l:end_col = l:match[2]

      if l:start_col <= a:cursor_col
            \ && a:cursor_col <= l:end_col
            \ && l:best_start_col < l:start_col
        let l:best_match = l:match
        let l:best_start_col = l:start_col
      endif

      let l:match = matchstrpos(a:text, l:pattern, l:match[2])
    endwhile
  endfor

  return l:best_match
endfunction

" s:replace_destination_with_link() {{{4
function! s:replace_destination_with_link(with_title, lnum, parts) abort
  let l:title = a:with_title ? s:get_url_title(a:parts.url) : ''
  let l:link = s:create_markdown_link(a:parts.url, l:title)
  let l:line = a:parts.prefix . l:link . a:parts.suffix

  call setline(a:lnum, l:line)

  " Move cursor to the end of the link text
  let l:col = strlen(a:parts.prefix) + strlen(l:title) + 2
  call cursor(a:lnum, l:col)
endfunction

" feat: link wrapping of selected destination (visual mode) {{{3
" s:md_link_wrap_selected_destination() {{{4
function! s:md_link_wrap_selected_destination(title_option) abort
  let l:with_title = a:title_option ==# s:WITH_TITLE
  let l:Replace_func = function(
        \ 's:replace_destination_with_link', [l:with_title])

  call s:replace_selected_destinations(l:Replace_func)
endfunction

xnoremap <silent> <Plug>(mda-link-wrap) :<C-u>call <SID>md_link_wrap_selected_destination('without_title')<CR>

" s:replace_selected_destinations() {{{4
function! s:replace_selected_destinations(Replace_func) abort
  let l:start_pos = getpos("'<")
  let l:end_pos = getpos("'>")
  let l:mode = visualmode()

  if l:mode ==# "\<C-V>"
    call s:replace_selected_block_destinations(
          \ l:start_pos, l:end_pos, a:Replace_func)
  elseif l:mode ==# 'V'
    call s:replace_selected_line_destinations(
          \ l:start_pos, l:end_pos, a:Replace_func)
  else
    call s:replace_selected_destination(
          \ l:start_pos, l:end_pos, a:Replace_func)
  endif
endfunction

" s:replace_selected_block_destinations() {{{4
function! s:replace_selected_block_destinations(
      \ start_pos, end_pos, Replace_func) abort
  let l:start_col = min([a:start_pos[2], a:end_pos[2]])
  let l:end_col = max([a:start_pos[2], a:end_pos[2]])

  for l:lnum in range(a:start_pos[1], a:end_pos[1])
    let l:line = getline(l:lnum)

    let l:destination = strpart(
          \ l:line, s:to_byte_idx(l:start_col),
          \ l:end_col - l:start_col + 1)

    let l:parts = {
          \ 'prefix': strpart(l:line, 0, s:prev(l:start_col)),
          \ 'url': l:destination,
          \ 'suffix': strpart(l:line, l:end_col),
          \ }

    call call(a:Replace_func, [l:lnum, l:parts])
  endfor
endfunction

" s:replace_selected_line_destinations() {{{4
function! s:replace_selected_line_destinations(start_pos, end_pos, Replace_func) abort
  for l:lnum in range(a:start_pos[1], a:end_pos[1])
    let l:line = getline(l:lnum)
    let l:destination = trim(l:line)

    let l:parts = {
          \ 'prefix': strpart(l:line, 0, match(l:line, '\S')),
          \ 'url': l:destination,
          \ 'suffix': '',
          \ }

    call call(a:Replace_func, [l:lnum, l:parts])
  endfor
endfunction

" s:replace_selected_destination() {{{4
function! s:replace_selected_destination(start_pos, end_pos, Replace_func) abort
  let l:parts = s:get_selected_url(a:start_pos, a:end_pos)

  if empty(l:parts)
    return
  endif

  call call(a:Replace_func, [a:start_pos[1], l:parts])
endfunction

" s:get_selected_url() {{{4
function! s:get_selected_url(start_pos, end_pos) abort
  " Only support single-line selections
  if a:start_pos[1] != a:end_pos[1]
    return {}
  endif

  let l:line = getline(a:start_pos[1])
  let l:start_col = a:start_pos[2]
  let l:end_col = a:end_pos[2]

  let l:url = strpart(l:line, s:to_byte_idx(l:start_col), l:end_col - l:start_col + 1)

  return {
        \ 'prefix': strpart(l:line, 0, s:prev(l:start_col)),
        \ 'url': l:url,
        \ 'suffix': strpart(l:line, l:end_col),
        \ }
endfunction

" feat: link replacement (with title) (normal mode) {{{3
" s:md_link_replace_in_normal_mode() {{{4
function! s:md_link_replace_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_LINK_MARKER, function('s:insert_link_replace_wrapper'))
endfunction

nnoremap <silent> <Plug>(mda-link-replace) :<C-u>set operatorfunc=<SID>md_link_replace_in_normal_mode<CR>g@

" s:insert_link_replace_wrapper() {{{4
function! s:insert_link_replace_wrapper(line, start_byte_idx, end_byte_idx, wrapper, mode) abort
  let l:middle = strpart(
        \ a:line, a:start_byte_idx,
        \ a:end_byte_idx - a:start_byte_idx)

  let l:title = s:get_url_title(l:middle)

  let l:wrapper = {
        \ 'start': '[' . l:title . '](',
        \ 'end': ')',
        \ }

  return s:insert_wrapper(
        \ a:line, a:start_byte_idx, a:end_byte_idx,
        \ l:wrapper, a:mode)
endfunction

" feat: link replacement of destination under cursor (with title) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-link-replace-auto) :<C-u>call <SID>md_link_wrap_destination_under_cursor('with_title')<CR>

" feat: link replacement of selected destination (with title) (visual mode) {{{3
" mappings {{{4
xnoremap <silent> <Plug>(mda-link-replace) :<C-u>call <SID>md_link_wrap_selected_destination('with_title')<CR>

" feat: link text wrapping (normal mode) {{{3
" s:md_link_wrap_link_text_in_normal_mode() {{{4
function! s:md_link_wrap_link_text_in_normal_mode(type) abort
  call s:wrap_link_text_in_normal_mode(a:type, 0)
endfunction

nnoremap <silent> <Plug>(mda-link-text-wrap) :<C-u>set operatorfunc=<SID>md_link_wrap_link_text_in_normal_mode<CR>g@

" s:wrap_link_text_in_normal_mode() {{{4
function! s:wrap_link_text_in_normal_mode(type, with_url) abort
  let l:wrapper = s:create_link_wrapper(a:with_url)
  call s:wrap_text_in_normal_mode(a:type, l:wrapper)
endfunction

" s:create_link_wrapper() {{{4
function! s:create_link_wrapper(with_url) abort
  let l:url = a:with_url ? s:get_clipboard_text() : ''

  return {
        \ 'start': '[',
        \ 'end': '](' . l:url . ')',
        \ }
endfunction

" feat: link text wrapping (visual mode) {{{3
" s:md_link_wrap_link_text_in_visual_mode() {{{4
function! s:md_link_wrap_link_text_in_visual_mode() abort
  call s:wrap_link_text_in_visual_mode(0)
endfunction

xnoremap <silent> <Plug>(mda-link-text-wrap) :<C-u>call <SID>md_link_wrap_link_text_in_visual_mode()<CR>

" s:wrap_link_text_in_visual_mode() {{{4
function! s:wrap_link_text_in_visual_mode(with_url) abort
  let l:wrapper = s:create_link_wrapper(a:with_url)
  call s:wrap_text_in_visual_mode(l:wrapper)
endfunction

" feat: link text wrapping with URL (normal mode) {{{3
" s:md_link_wrap_link_text_with_url_in_normal_mode() {{{4
function! s:md_link_wrap_link_text_with_url_in_normal_mode(type) abort
  call s:wrap_link_text_in_normal_mode(a:type, 1)
endfunction

nnoremap <silent> <Plug>(mda-link-text-wrap-url) :<C-u>set operatorfunc=<SID>md_link_wrap_link_text_with_url_in_normal_mode<CR>g@

" feat: link text wrapping with URL (visual mode) {{{3
" s:md_link_wrap_link_text_with_url_in_visual_mode() {{{4
function! s:md_link_wrap_link_text_with_url_in_visual_mode() abort
  call s:wrap_link_text_in_visual_mode(1)
endfunction

xnoremap <silent> <Plug>(mda-link-text-wrap-url) :<C-u>call <SID>md_link_wrap_link_text_with_url_in_visual_mode()<CR>

" 6.7 Images {{{2
" feat: image insertion (clipboard, without title, before cursor) (normal mode) {{{3
" s:md_image_insert() {{{4
function! s:md_image_insert(source, cursor_position) abort
  let l:after_cursor = a:cursor_position ==# s:AFTER_CURSOR

  call s:insert_image_from_source(a:source, l:after_cursor)
endfunction

nnoremap <silent> <Plug>(mda-img-clip-before) :<C-u>call <SID>md_image_insert('clipboard', 'before_cursor')<CR>

" s:insert_image_from_source() {{{4
function! s:insert_image_from_source(source, after_cursor) abort
  let l:destination = s:get_destination_from_source(a:source)

  let l:image = s:create_markdown_image(l:destination)
  call s:insert_text_at_cursor(l:image, a:after_cursor, 0)
endfunction

" s:create_markdown_image() {{{4
function! s:create_markdown_image(destination) abort
  return '!' . s:create_markdown_link(a:destination, '')
endfunction

" feat: image insertion (clipboard, without title, after cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-img-clip-after) :<C-u>call <SID>md_image_insert('clipboard', 'after_cursor')<CR>

" feat: image insertion (register, without title, before cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-img-reg-before) :<C-u>call <SID>md_image_insert('register', 'before_cursor')<CR>

" feat: image insertion (register, without title, after cursor) (normal mode) {{{3
" mappings {{{4
nnoremap <silent> <Plug>(mda-img-reg-after) :<C-u>call <SID>md_image_insert('register', 'after_cursor')<CR>

" feat: image wrapping (normal mode) {{{3
" constants {{{4
let s:MD_IMAGE_MARKER = {
      \ 'start': '![](',
      \ 'end': ')',
      \ }

" s:md_image_wrap_in_normal_mode() {{{4
function! s:md_image_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_IMAGE_MARKER)
endfunction

nnoremap <silent> <Plug>(mda-img-wrap) :<C-u>set operatorfunc=<SID>md_image_wrap_in_normal_mode<CR>g@

" feat: image wrapping of destination under cursor (normal mode) {{{3
" s:md_image_wrap_destination_under_cursor() {{{4
function! s:md_image_wrap_destination_under_cursor() abort
  let l:parts = s:split_line_at_destination_under_cursor()

  if empty(l:parts)
    return
  endif

  call s:replace_destination_with_image(
        \ line('.'), l:parts)
endfunction

nnoremap <silent> <Plug>(mda-img-wrap-auto) :<C-u>call <SID>md_image_wrap_destination_under_cursor()<CR>

" s:replace_destination_with_image() {{{4
function! s:replace_destination_with_image(lnum, parts) abort
  let l:image = s:create_markdown_image(a:parts.url)
  let l:line = a:parts.prefix . l:image . a:parts.suffix

  call setline(a:lnum, l:line)

  " Move cursor to the end of the link text
  let l:col = strlen(a:parts.prefix) + 3
  call cursor(a:lnum, l:col)
endfunction

" feat: image wrapping of selected destination (visual mode) {{{3
" s:md_image_wrap_selected_destination() {{{4
function! s:md_image_wrap_selected_destination() abort
  call s:replace_selected_destinations(
        \ function('s:replace_destination_with_image'))
endfunction

xnoremap <silent> <Plug>(mda-img-wrap) :<C-u>call <SID>md_image_wrap_selected_destination()<CR>

" 6.8 Autolinks {{{2
" feat: url wrapping (normal mode) {{{3
" constants {{{4
let s:MD_AUTO_LINK_MARKER = {
      \ 'start': '<',
      \ 'end': '>',
      \ }

" s:md_auto_link_wrap_in_normal_mode() {{{4
function! s:md_auto_link_wrap_in_normal_mode(type) abort
  call s:wrap_text_in_normal_mode(a:type, s:MD_AUTO_LINK_MARKER)
endfunction

nnoremap <silent> <Plug>(mda-auto-link-wrap) :<C-u>set operatorfunc=<SID>md_auto_link_wrap_in_normal_mode<CR>g@

" feat: url wrapping of destination under cursor (normal mode) {{{3
" s:md_auto_link_wrap_destination_under_cursor() {{{4
function! s:md_auto_link_wrap_destination_under_cursor() abort
  let l:parts = s:split_line_at_destination_under_cursor()

  if empty(l:parts)
    return
  endif

  call s:replace_destination_with_auto_link(
        \ line('.'), l:parts)
endfunction

nnoremap <silent> <Plug>(mda-auto-link-wrap-auto) :<C-u>call <SID>md_auto_link_wrap_destination_under_cursor()<CR>

" s:replace_destination_with_auto_link() {{{4
function! s:replace_destination_with_auto_link(lnum, parts) abort
  let l:line = a:parts.prefix . '<' . a:parts.url . '>' . a:parts.suffix

  call setline(a:lnum, l:line)

  let l:col = s:next(col('.'))
  call cursor(a:lnum, l:col)
endfunction

" feat: url wrapping of selected destination (visual mode) {{{3
function! s:md_auto_link_wrap_selected_destination() abort
  call s:replace_selected_destinations(
        \ function('s:replace_destination_with_auto_link'))
endfunction

xnoremap <silent> <Plug>(mda-auto-link-wrap) :<C-u>call <SID>md_auto_link_wrap_selected_destination()<CR>

" Utility functions {{{1
" Definitions {{{2
" Directions {{{3
" constants {{{4
let s:TO_LEFT = -1
let s:TO_RIGHT = 1

" Modes {{{3
" constants {{{4
let s:VISUAL_MODE = 'visual'

" Number operations {{{2
" Previous and next {{{3
" s:prev() {{{4
function! s:prev(number) abort
  return a:number - 1
endfunction

" s:next() {{{4
function! s:next(number) abort
  return a:number + 1
endfunction

" Range operations {{{3
" s:count_between() {{{4
function! s:count_between(start, end)
  return a:end - a:start - 1
endfunction

" Position {{{2
" Index and number conversion {{{3
" s:to_col() {{{4
function! s:to_col(idx) abort
  return a:idx + 1
endfunction

" s:to_lnum() {{{4
function! s:to_lnum(idx) abort
  return a:idx + 1
endfunction

" s:to_count() {{{4
function! s:to_count(idx) abort
  return a:idx + 1
endfunction

" s:to_idx() {{{4
function! s:to_idx(number) abort
  return a:number - 1
endfunction

" s:to_byte_idx() {{{4
function! s:to_byte_idx(number) abort
  return a:number - 1
endfunction

" Modeline {{{1
" vim:set ts=8 sts=2 sw=2 tw=0:
" vim:set foldmethod=marker:
