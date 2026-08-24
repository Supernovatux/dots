require('nvim-autopairs').setup {
  check_ts = true,               -- use treesitter to avoid pairing inside strings/comments
  enable_check_bracket_line = true, -- skip pair if closing bracket already exists on line
  ignored_next_char = '[%w%.]', -- don't pair when cursor is before a word char or dot
  fast_wrap = {
    map = '<M-w>',   -- Alt+w wraps the word/selection to the right in a chosen pair
    chars = { '{', '[', '(', '"', "'" },
    pattern = [=[[%'%"%>%]%)%}%,]]=],
    end_key = '$',
    cursor_pos_before = false,
  },
}

require('which-key').add {
  { '<M-w>', desc = 'Autopairs: wrap word right', mode = 'i' },
}
