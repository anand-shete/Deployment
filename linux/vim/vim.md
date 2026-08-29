# Basic navigation

`h`: left
`j`: down
`k`: up
`l`: right
`0`: beginning of the line
`$`: end of the line
`gg`: beginning of the file
`G`: end of the file
`Ctrl+d`: Move half-page down
`Ctrl+u`: Move half-page up
`w` : forward to the start of the next word
`b` : backward to the start of the previous word
`e` : forward to the end of the word
`ge` : backward to the end of the previous word

# Switch to insert mode

`i`: Insert mode before the cursor
`I`: Insert mode at the beginning of the line
`a`: Insert mode after the cursor
`A`: Insert mode at the end of the line
`o`: Open a new line below the current line and enter insert mode
`O`: Open a new line above the current line and enter insert mode

# Delete, Copy and Paste

`x` : Delete the character under the cursor
`dd` : Delete current line
`dw` : Delete to the start of the next word
`cw` : Change (delete and enter Insert mode) to the start of the next word
`cc` : Change the entire line
`D` : Delete from cursor to the end of the line
`C` : Change from cursor to the end of the line
`yy` : Copy current line
`p` : Paste below the cursor
`P` : Paste above the cursor
`ggdG` : Clear contents of a file

# Undo and Redo

`u` : Undo the last change
`Ctrl + r` : Redo the change that was just undone

# Search and Replace

`/`: Search for a pattern
`n`: Repeat last search in the same direction
`N`: Repeat last search in the opposite direction
`:%s/old/new/g`: Replace all occurrences of old with new in the file

# Exiting

`q`: Quit/Start recording
`:w <path>`: Save the file to path
`:q`: Quit Vim (fails if there are unsaved changes)
`:wq`: Save and quit
`:q!`: Quit without saving

# Visual Modes (Selecting Text)

`v` : Character-wise highlight
`V` : Line-wise highlight
`Ctrl + v` : Block-wise highlight
`d` : Delete selected highlight and switch normal mode
