<a id="dired-the-file-manager"></a>

# Dired, the file manager

Dired shows a folder as a buffer. <kbd>SPC o -</kbd> opens the folder of the current file and <kbd>SPC f d</kbd> asks for one. Usual movements and searches work.


<a id="moving-around"></a>

## Moving around

| Keys | What it does | Command |
|---|---|---|
| <kbd>RET</kbd>, <kbd>l</kbd> | Open the file or folder | `dired-find-file` |
| <kbd>-</kbd>, <kbd>h</kbd> | Parent folder | `dired-up-directory` |
| <kbd>g o</kbd> | Open in another window | `dired-find-file-other-window` |
| <kbd>g O</kbd> | Look at it without leaving | `dired-view-file` |
| <kbd>TAB</kbd> | Unfold a folder in place | `dirvish-subtree-toggle` |
| <kbd>(</kbd> | Hide or show the details | `dired-hide-details-mode` |
| <kbd>o</kbd> | Sort by name or by date | `dired-sort-toggle-or-edit` |
| <kbd>g r</kbd> | Read the folder again | `revert-buffer` |
| <kbd>?</kbd> | Menu with all commands | `dirvish-dispatch` |
| <kbd>q</kbd> | Leave | `dirvish-quit` |


<a id="marking"></a>

## Marking

| Keys | What it does | Command |
|---|---|---|
| <kbd>m</kbd> | Mark | `dired-mark` |
| <kbd>u</kbd> | Unmark | `dired-unmark` |
| <kbd>U</kbd> | Unmark all | `dired-unmark-all-marks` |
| <kbd>t</kbd> | Swap marked and unmarked | `dired-toggle-marks` |
| <kbd>% m</kbd> | Mark names that match a regular expression | `dired-mark-files-regexp` |
| <kbd>&#42; /</kbd> | Mark all folders | `dired-mark-directories` |


<a id="acting-on-files"></a>

## Acting on files

These act on the marked files, or on the one at the cursor when nothing is marked.

| Keys | What it does | Command |
|---|---|---|
| <kbd>C</kbd> | Copy | `dired-do-copy` |
| <kbd>R</kbd> | Rename or move | `dired-do-rename` |
| <kbd>D</kbd> | Delete | `dired-do-delete` |
| <kbd>d</kbd> | Flag for deletion | `dired-flag-file-deletion` |
| <kbd>x</kbd> | Delete the flagged ones | `dired-do-flagged-delete` |
| <kbd>+</kbd> | New folder | `dired-create-directory` |
| <kbd>M</kbd> | Change permissions | `dired-do-chmod` |
| <kbd>Z</kbd> | Compress or unpack | `dired-do-compress` |
| <kbd>!</kbd> | Run a shell command on them | `dired-do-shell-command` |
| <kbd>Q</kbd> | Search and replace inside them | `dired-do-find-regexp-and-replace` |
| <kbd>Y</kbd> | Copy their names | `dired-copy-filename-as-kill` |

To move files between folders, open both in two windows: Dired then suggests the other window's folder as the destination.


<a id="renaming-by-editing"></a>

## Renaming by editing

<kbd>i</kbd> or <kbd>C-c C-e</kbd> makes the names editable. Change them with everything you know: `:%s`, macros, column selection. <kbd>Z Z</kbd> renames the files, <kbd>Z Q</kbd> cancels, and so does <kbd>ESC</kbd> in Normal state.

It also works from a file prompt: press <kbd>SPC f f</kbd>, go to a folder, type a part of the names, and press <kbd>C-c C-e</kbd>. The matching files open in a panel that is already editable.

---

[← Working with code](12-working-with-code.md) · [Contents](README.md) · [Git →](14-git.md)
