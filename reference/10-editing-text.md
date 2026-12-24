<a id="editing-text"></a>

# Editing text

This chapter assumes the basics from the [tutorial](../tutorial.md#lesson-2-editing-with-modes) and lists what Doom adds to Vim or does differently.


<a id="states"></a>

## States

| State | For | Enter with | Cursor |
|---|---|---|---|
| Normal | moving and commands | <kbd>ESC</kbd> | block |
| Insert | typing | <kbd>i</kbd>, <kbd>a</kbd>, <kbd>o</kbd>, <kbd>c</kbd>… | bar |
| Visual | selecting | <kbd>v</kbd>, <kbd>V</kbd>, <kbd>C-v</kbd> | hollow block |
| Replace | typing over | <kbd>R</kbd> |  |
| Emacs | keys of plain Emacs | <kbd>C-z</kbd> | block in another colour |

<kbd>C-z</kbd> also leaves Emacs state. <kbd>&#92;</kbd> in Normal state runs just the next key as plain Emacs would.


<a id="what-differs-from-vim"></a>

## What differs from Vim

| Keys | In Doom |
|---|---|
| <kbd>s</kbd>, <kbd>S</kbd> | jump to a pair of characters; use <kbd>c l</kbd> and <kbd>c c</kbd> for Vim's meaning |
| <kbd>Y</kbd> | copies to the end of the line, like <kbd>D</kbd> and <kbd>C</kbd> |
| <kbd>g t</kbd>, <kbd>g T</kbd> | switch workspaces, which take the place of tabs |
| <kbd>K</kbd> | documentation for the thing here |
| <kbd>g r</kbd> | runs the code you select (see [Running code](12-working-with-code.md#running-code)) |
| <kbd>C-w o</kbd> | enlarges the window instead of closing the others |
| <kbd>g c</kbd> | comments |


<a id="targets"></a>

## Targets

Actions (<kbd>d</kbd> delete, <kbd>c</kbd> change, <kbd>y</kbd> copy, <kbd>v</kbd> select, <kbd>g c</kbd> comment, <kbd>=</kbd> indent) combine with targets. `i` is the inside, `a` includes the surroundings.

| Target | Means |
|---|---|
| <kbd>i w</kbd>, <kbd>i W</kbd>, <kbd>i o</kbd> | word, anything between spaces, symbol |
| <kbd>i s</kbd>, <kbd>i p</kbd> | sentence, paragraph |
| <kbd>i "</kbd>, <kbd>i '</kbd>, <kbd>i q</kbd> | quotes; `q` is any kind |
| <kbd>i (</kbd>, <kbd>i &#91;</kbd>, <kbd>i {</kbd>, <kbd>i B</kbd> | brackets; `B` is any kind |
| <kbd>i t</kbd>, <kbd>i x</kbd> | HTML tag, HTML attribute |
| <kbd>i a</kbd> | argument of a function |
| <kbd>i f</kbd> | function |
| <kbd>i c</kbd> | comment |
| <kbd>i i</kbd>, <kbd>i k</kbd>, <kbd>i j</kbd> | lines with this indentation; plus the line above; plus above and below |
| <kbd>i u</kbd> | URL |
| <kbd>i g</kbd> | the whole buffer |

So <kbd>d a a</kbd> deletes an argument with its comma, <kbd>y i g</kbd> copies the entire file, and <kbd>g c i f</kbd> comments out a function.


<a id="surrounding"></a>

## Surrounding

| Keys | What it does |
|---|---|
| <kbd>y s i w "</kbd> | put quotes around the word |
| <kbd>y s s )</kbd> | put parentheses around the line |
| <kbd>c s " '</kbd> | change double quotes to single ones |
| <kbd>d s (</kbd> | remove parentheses |
| <kbd class="v" title="Visual state">S</kbd><sup>v</sup> | put the character you type next around the selection |

An opening bracket adds spaces inside, a closing one does not: <kbd>y s i w (</kbd> gives `( word )`, <kbd>y s i w )</kbd> gives `(word)`.


<a id="changing-lines-and-values"></a>

## Changing lines and values

| Keys | What it does | Command |
|---|---|---|
| <kbd>g c c</kbd> | Comment or uncomment the line |  |
| <kbd>&#93; SPC</kbd> | Empty line below | `+evil/insert-newline-below` |
| <kbd>&#91; SPC</kbd> | Empty line above | `+evil/insert-newline-above` |
| <kbd>J</kbd> | Join with the next line | `evil-join` |
| <kbd>g =</kbd>, <kbd>g -</kbd> | Add one to, subtract one from the number here |  |
| <kbd>g u</kbd> | Lower case | `evil-downcase` |
| <kbd>g U</kbd> | Upper case | `evil-upcase` |
| <kbd>g l</kbd> | Align at a character: <kbd>g l i p =</kbd> | `evil-lion-left` |
| <kbd>g x</kbd> | Exchange two pieces: use it on one, then on the other | `evil-exchange` |
| <kbd>g q</kbd> | Wrap long lines | `evil-fill-and-move` |
| <kbd>=</kbd> | Fix the indentation | `evil-indent` |
| <kbd class="v" title="Visual state">&#60;</kbd><sup>v</sup> | Shift the selection left and keep it | `+evil/shift-left` |
| <kbd class="v" title="Visual state">&#62;</kbd><sup>v</sup> | Shift the selection right and keep it | `+evil/shift-right` |
| <kbd>SPC c w</kbd> | Remove spaces at the ends of lines | `delete-trailing-whitespace` |


<a id="copy-paste-and-registers"></a>

## Copy, paste and registers

In a graphical window, copying puts the text on the system clipboard and pasting takes it from there. In a terminal this needs the `:os tty` module.

| Keys | What it does | Command |
|---|---|---|
| <kbd>p</kbd> | Paste after | `evil-paste-after` |
| <kbd>P</kbd> | Paste before | `evil-paste-before` |
| <kbd>C-p</kbd> | Right after pasting: replace it with an older copy | `evil-paste-pop` |
| <kbd>SPC i y</kbd> | Choose from everything you have copied |  |
| <kbd>SPC i r</kbd> | Show the registers | `evil-show-registers` |
| <kbd>g p</kbd> | Select what you just pasted | `+evil/reselect-paste` |

<kbd>" a y</kbd> copies into register `a`, <kbd>" a p</kbd> pastes from it, and <kbd>" 0 p</kbd> pastes the last thing you *copied*, ignoring what you deleted since.


<a id="undo"></a>

## Undo

| Keys | What it does | Command |
|---|---|---|
| <kbd>u</kbd> | Undo | `evil-undo` |
| <kbd>C-r</kbd> | Redo | `evil-redo` |
| <kbd>SPC s u</kbd> | Show the history as a tree | `vundo` |

If you undo, type something else and then want the first version back, it is not lost: it is a branch in the tree. There, <kbd>h</kbd> and <kbd>l</kbd> walk along the history, <kbd>j</kbd> and <kbd>k</kbd> change the branch, <kbd>RET</kbd> accepts and <kbd>q</kbd> cancels. The history is saved with the file and survives a restart.


<a id="macros"></a>

## Macros

<kbd>q a</kbd> records into register `a`, <kbd>q</kbd> stops, <kbd>@ a</kbd> plays it, <kbd>@ @</kbd> repeats. <kbd>10 @ a</kbd> plays it ten times. With lines selected, <kbd class="v" title="Visual state">@</kbd><sup>v</sup> plays a macro on each line.


<a id="several-cursors"></a>

## Several cursors

This needs the `:editor multiple-cursors` module.

| Keys | What it does |
|---|---|
| <kbd>M-d</kbd> | mark the word here, and with each press the next occurrence; then edit all of them together |
| <kbd class="v" title="Visual state">R</kbd><sup>v</sup> | mark all occurrences of the selection |
| <kbd>g z d</kbd> | add a cursor at the next occurrence |
| <kbd>g z j</kbd>, <kbd>g z k</kbd> | add a cursor on the line below, above |
| <kbd>g z z</kbd> | put a cursor here; <kbd>g z t</kbd> freezes and unfreezes them |
| <kbd>g z q</kbd> | remove all cursors |

Without the module there are good substitutes: <kbd>C-v</kbd> with <kbd class="v" title="Visual state">I</kbd><sup>v</sup> for columns, `:%s` with preview for words, and <kbd>.</kbd> with <kbd>n</kbd> for repeating a change at the next match.


<a id="folding"></a>

## Folding

| Keys | What it does | Command |
|---|---|---|
| <kbd>z a</kbd> | Fold or unfold |  |
| <kbd>z o</kbd>, <kbd>z c</kbd> | Open, close |  |
| <kbd>z O</kbd> | Open with everything inside |  |
| <kbd>z m</kbd>, <kbd>z r</kbd> | Close all, open all |  |
| <kbd>z j</kbd> | Next fold | `+fold/next` |
| <kbd>z k</kbd> | Previous fold | `+fold/previous` |
| <kbd>z f</kbd> | Fold any lines you choose; <kbd>z d</kbd> removes the fold | `evil-vimish-fold/create` |


<a id="ex-commands"></a>

## Ex commands

<kbd>:</kbd> accepts Vim's commands, and some that Doom adds:

| Command | What it does |
|---|---|
| `:al /=/` | align the selected lines at = |
| `:rev` | reverse the order of the lines |
| `:retab` | turn tabs into spaces or back |
| `:na` | narrow to the selection |
| `:@` | run a macro on every line |
| `:mv name`, `:cp name`, `:rm` | move, copy, delete this file |
| `:cd`, `:pwd` | change, show the current folder |
| `:pg text` | search the project |
| `:kill`, `:killo`, `:killa` | close this buffer, the others, all |
| `:tabs`, `:tabn name`, `:tabc` | list, create, delete workspaces |
| `:mk`, `:com cmd` | run make, run a command and show its output |
| `:lo words` | look something up online |
| `:msg` | show the messages |

---

[← Projects](09-projects.md) · [Contents](README.md) · [Completion and snippets →](11-completion-and-snippets.md)
