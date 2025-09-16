"=============================================================================
" PLUGIN: vim_pager_color.vim
" DESCRIPTION: A Vim plugin to handle 24-bit true colors (RGB) from ANSI escape codes.
" AUTHOR: Your Name Here
" LICENSE: MIT
"=============================================================================

" Ensure the plugin is loaded only once
if exists('g:loaded_vim_pager_color')
    finish
endif
let g:loaded_vim_pager_color = 1

" Command to apply true color highlighting and concealing
command! VimPagerColor call vim_pager_color#Apply()

" Define a global variable for the log file path
"let g:vim_pager_color_debug_log = expand('~/code/vim-pager-color/workspace/vim_pager_color_debug.log')

" Function to append a message to the debug log file
"function! s:Log(message)
"    call writefile([strftime('%Y-%m-%d %H:%M:%S') . ' ' . a:message], g:vim_pager_color_debug_log, 'a')
"endfunction

" Define the main function to handle the logic
" Define the main function to handle the logic
function! vim_pager_color#Apply() abort
    "call s:Log('Starting vim_pager_color#Apply() with conceal.')
    "call s:Log("--------------------------------------------------")

    setlocal conceallevel=3
    setlocal concealcursor=n

    syntax clear

    " Define a syntax group to conceal *all* ANSI codes
    syntax match vimPagerAnsiEscape "\e\[[0-9;:]*m" conceal

    let l:lines = getline(1, '$')
    let l:line_num = 1
    
    for l:line in l:lines
        " Log the full line before processing
        "call s:Log("Processing line " . l:line_num . ": " . l:line)
   
        let l:col_num = 1
        let l:current_group = 'Normal'
        
        " Use a while loop to find and process each ANSI code
        let l:temp_line = l:line
        
        while l:temp_line =~# '\e\[38[:;]2[:;]\d\+[:;]\d\+[:;]\d\+m'
            " Find the start and end of the first ANSI code
            let l:start_pos = match(l:temp_line, '\e\[38[:;]2[:;]\d\+[:;]\d\+[:;]\d\+m')
            let l:end_pos = matchend(l:temp_line, '\e\[38[:;]2[:;]\d\+[:;]\d\+[:;]\d\+m')

            " Extract the text part and the ANSI code itself
            let l:text_part = strpart(l:temp_line, 0, l:start_pos)
            let l:code = strpart(l:temp_line, l:start_pos, l:end_pos - l:start_pos)

            " Highlight the text part
            if !empty(l:text_part)
                "call s:Log("<color:" . l:current_group . ">" . l:text_part)
                call matchaddpos(l:current_group, [[l:line_num, l:col_num, len(l:text_part)]])
                let l:col_num += len(l:text_part)
            endif

            " Log the ANSI code part
            "call s:Log("<ansi:" . l:code . ">")
            let l:col_num += len(l:code)

            " Extract and set the new color
            let l:stripped_code = substitute(l:code, '\e\[38[:;]2[:;]\|\m', '', 'g')
            let l:color_parts = split(l:stripped_code, '[:;]')
            
            if len(l:color_parts) == 3
                let l:r = l:color_parts[0]
                let l:g = l:color_parts[1]
                let l:b = l:color_parts[2]

                let l:hex_color = printf('#%02x%02x%02x', l:r, l:g, l:b)
                let l:current_group = 'VimPagerColor_' . l:r . '_' . l:g . '_' . l:b
                
                execute 'highlight' l:current_group 'guifg=' . l:hex_color
            endif
            
            " Update the temp line to the remainder of the string
            let l:temp_line = strpart(l:temp_line, l:end_pos)
        endwhile

        " Highlight any remaining text after the last ANSI code
        if !empty(l:temp_line)
            "call s:Log("<color:" . l:current_group . ">" . l:temp_line)
            call matchaddpos(l:current_group, [[l:line_num, l:col_num, len(l:temp_line)]])
        endif
        
        " Log the end of the line token
        "call s:Log("<Eol>")
    
        let l:line_num += 1
    endfor
    "call s:Log('vim_pager_color#Apply() finished.')
endfunction
