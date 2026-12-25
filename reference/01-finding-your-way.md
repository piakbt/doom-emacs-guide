<a id="finding-your-way"></a>

# Finding your way


<a id="how-keys-are-written"></a>

## How keys are written

A space separates keys pressed in sequence, a dash joins keys held together. `C-` is Control, `M-` is Alt (Option on a Mac), `S-` is Shift, `s-` is Super (Command on a Mac). A capital letter means Shift. <kbd>SPC</kbd>, <kbd>RET</kbd>, <kbd>TAB</kbd>, <kbd>ESC</kbd> and <kbd>DEL</kbd> are the space bar, Enter, Tab, Escape and Backspace.

Keys are meant for Normal state. A small `i` after a key, as in <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup>, means that you press it in Insert state, and a small `v`, as in <kbd class="v" title="Visual state">S</kbd><sup>v</sup>, with a selection. The tables give the name of the command as well, because the name is what you need for <kbd>SPC :</kbd>, for the help system and for your own key bindings.


<a id="the-levels-of-doom"></a>

## The levels of Doom

| Level | What it is | Chapter |
|---|---|---|
| Frame | what your operating system calls a window | [Frames](04-windows.md#frames) |
| Workspace | a set of windows plus a list of buffers; one per project | [Workspaces and sessions](06-workspaces-and-sessions.md#workspaces-and-sessions) |
| Window | a pane that shows one buffer | [Windows](04-windows.md#windows) |
| Popup | a temporary window at the edge, outside of your layout | [Panels and popups](05-panels-and-popups.md#panels-and-popups) |
| Buffer | text in memory: a file, a help page, a terminal, a Git status | [Buffers](03-buffers.md#buffers) |
| File | what is on disk | [Files](02-files.md#files) |

A buffer can be shown in several windows, or in none. Closing a window never closes its buffer. Closing a buffer never deletes its file.


<a id="the-leader-key"></a>

## The leader key

<kbd>SPC</kbd> opens the main menu. It works in Normal, Visual and Motion states. In Insert and Emacs state, where the space bar types a space, use <kbd class="i" title="Insert state">M-SPC</kbd><sup>i</sup>.

| Menu | Holds | Menu | Holds |
|---|---|---|---|
| <kbd>SPC b</kbd> | buffers | <kbd>SPC o</kbd> | open: tools and panels |
| <kbd>SPC c</kbd> | code | <kbd>SPC p</kbd> | projects |
| <kbd>SPC f</kbd> | files | <kbd>SPC q</kbd> | quit and sessions |
| <kbd>SPC g</kbd> | Git | <kbd>SPC s</kbd> | search |
| <kbd>SPC h</kbd> | help | <kbd>SPC t</kbd> | toggles |
| <kbd>SPC i</kbd> | insert | <kbd>SPC w</kbd> | windows |
| <kbd>SPC n</kbd> | notes, Org | <kbd>SPC TAB</kbd> | workspaces |

The complete menu is in the [appendix](24-appendix-the-complete-leader-menu.md#appendix-the-complete-leader-menu).

Some keys sit directly on the first level because they are used all the time:

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC SPC</kbd> | Find a file in the project | `projectile-find-file` |
| <kbd>SPC .</kbd> | Find a file, starting in the current folder | `find-file` |
| <kbd>SPC ,</kbd> | Switch to a buffer of this workspace | `persp-switch-to-buffer` |
| <kbd>SPC &#60;</kbd> | Switch to any buffer | `switch-to-buffer` |
| <kbd>SPC &#96;</kbd> | Back to the previous buffer | `evil-switch-to-windows-last-buffer` |
| <kbd>SPC /</kbd> | Search the project | `+default/search-project` |
| <kbd>SPC &#42;</kbd> | Search the project for the symbol here | `+default/search-project-for-symbol-at-point` |
| <kbd>SPC '</kbd> | Reopen the last search or list | `vertico-repeat` |
| <kbd>SPC :</kbd> | Run any command by name | `execute-extended-command` |
| <kbd>SPC ;</kbd> | Evaluate an Emacs Lisp expression | `pp-eval-expression` |
| <kbd>SPC x</kbd> | Show or hide the scratch buffer | `doom/toggle-scratch-buffer` |
| <kbd>SPC X</kbd> | Org capture: write down a note or a task | `org-capture` |
| <kbd>SPC &#126;</kbd> | Show or hide the last popup | `+popup/toggle` |
| <kbd>SPC RET</kbd> | Jump to a bookmark | `bookmark-jump` |
| <kbd>SPC a</kbd> | Actions for the thing at the cursor | `embark-act` |
| <kbd>SPC u</kbd> | Prefix argument for the next command | `universal-argument` |


<a id="keys-as-words"></a>

## Keys as words

You can remember most of the menu as short phrases instead of key sequences. Every submenu has a name, which the menu panel shows, and in most cases its key is the first letter of the name. So <kbd>SPC f f</kbd> is *file, find*, and in an Org file <kbd>SPC m d s</kbd> is *mode, date, schedule*.

| Keys | Read it as | Command |
|---|---|---|
| <kbd>SPC f f</kbd> | file, find | `find-file` |
| <kbd>SPC f s</kbd> | file, save | `basic-save-buffer` |
| <kbd>SPC f r</kbd> | file, recent | `recentf-open-files` |
| <kbd>SPC b s</kbd> | buffer, save | `basic-save-buffer` |
| <kbd>SPC b k</kbd> | buffer, kill | `kill-current-buffer` |
| <kbd>SPC w s</kbd> | window, split | `evil-window-split` |
| <kbd>SPC w v</kbd> | window, vertical split | `evil-window-vsplit` |
| <kbd>SPC p p</kbd> | project, project | `projectile-switch-project` |
| <kbd>SPC s p</kbd> | search, project | `+default/search-project` |
| <kbd>SPC g g</kbd> | git, git | `magit-status` |
| <kbd>SPC h k</kbd> | help, key | `describe-key` |
| <kbd>SPC h f</kbd> | help, function | `describe-function` |
| <kbd>SPC t l</kbd> | toggle, line numbers | `doom/toggle-line-numbers` |
| <kbd>SPC q r</kbd> | quit, restart | `doom/restart` |
| <kbd>SPC n a</kbd> | notes, agenda | `org-agenda` |
| <kbd>SPC n s</kbd> | notes, search | `+default/org-notes-search` |

Say the words while you press the keys. After a few days the phrase comes first and the fingers follow.

**A few patterns save even more memory:**

-   **First the area, then the action.** If you know what you are dealing with (a file, a buffer, a window), you know the first letter. Press it and read the rest.
-   **A letter pressed twice is the most common action of the menu:** <kbd>SPC f f</kbd>, <kbd>SPC b b</kbd>, <kbd>SPC p p</kbd>, <kbd>SPC g g</kbd>, <kbd>SPC s s</kbd>, <kbd>SPC n n</kbd>, <kbd>SPC TAB TAB</kbd>.
-   **A capital letter is a variation of the small one:** larger, elsewhere, or the opposite. <kbd>SPC b k</kbd> kills this buffer, <kbd>SPC b K</kbd> all of them. <kbd>SPC s p</kbd> searches this project, <kbd>SPC s P</kbd> another one.
-   **Brackets mean previous and next:** <kbd>&#91; b</kbd> and <kbd>&#93; b</kbd> for buffers, <kbd>&#91; d</kbd> and <kbd>&#93; d</kbd> for Git differences, <kbd>&#91; w</kbd> and <kbd>&#93; w</kbd> for workspaces.
-   **h j k l are directions everywhere:** left, down, up, right, for the cursor, for windows and in lists.
-   **Vim's own keys are words too:** <kbd>c i w</kbd> is *change inner word*, <kbd>d a p</kbd> is *delete a paragraph*.

**Some keys are not words,** and there is no point in looking for one:

-   <kbd>SPC x</kbd> is the scratch buffer and <kbd>SPC X</kbd> is Org capture. The first is a draft pad, the second files a note in your Org files.
-   <kbd>SPC m</kbd> is officially the *local leader*. Reading it as *mode* works well, because the menu belongs to the current major mode.
-   When a letter is taken, another one from the word has to do: in Org files <kbd>SPC m b</kbd> is the menu for ta<b>b</b>les, because <kbd>SPC m t</kbd> is *todo*.
-   <kbd>SPC ,</kbd>, <kbd>SPC .</kbd>, <kbd>SPC &#96;</kbd> and the other signs have no word. They are used so often that the fingers learn them quickly.

Is this official? The names of the menus are: they are part of Doom, and you see them in the panel. The readings of the single keys and the patterns are this guide's, drawn from Doom's key definitions; Doom's own documentation does not explain them.


<a id="the-local-leader"></a>

## The local leader

<kbd>SPC m</kbd> opens a menu that belongs to the current *major mode*, the kind of file you are in. In Org files it is long, in a shell script it is short, and in some buffers it is empty. Look there first when you want something specific to a language. In Insert state the key is <kbd class="i" title="Insert state">M-SPC m</kbd><sup>i</sup>.


<a id="the-menu-panel"></a>

## The menu panel

The panel that appears after a pause belongs to a package called which-key. While it is open:

-   <kbd>C-h</kbd> lets you page through a long menu: `j` shows the next page, `k` the previous one, and `u` takes back the last key.
-   <kbd>ESC</kbd> cancels.

The panel lists what is possible *after* the keys you have pressed, so it also works after <kbd>g</kbd>, <kbd>z</kbd>, <kbd>&#93;</kbd>, <kbd>&#91;</kbd> and <kbd>C-w</kbd>.


<a id="prefix-arguments"></a>

## Prefix arguments

Many commands do something slightly different when you press <kbd>SPC u</kbd> first. Help for a command usually says what. For example, <kbd>SPC u SPC TAB d</kbd> asks which workspace to delete instead of deleting the current one. In plain Emacs this key is `C-u`; in Doom <kbd>C-u</kbd> scrolls up.

Vim-style counts work for movements and edits: <kbd>5 j</kbd> goes five lines down, <kbd>3 d d</kbd> cuts three lines.


<a id="getting-out"></a>

## Getting out

| Situation | Keys |
|---|---|
| Any mode, back to Normal | <kbd>ESC</kbd> |
| Close popups, clear search highlighting | <kbd>ESC</kbd> in Normal state |
| Cancel a prompt or a running command | <kbd>ESC</kbd> or <kbd>C-g</kbd> |
| Leave a help page, Dired, Magit | <kbd>q</kbd> |
| Finish an editing buffer (commit message, renaming, note) | <kbd>Z Z</kbd> to accept, <kbd>Z Q</kbd> to cancel |
| The cursor changed colour and letters behave strangely | You are in Emacs state; press <kbd>C-z</kbd> |

---

[Contents](README.md) · [Files →](02-files.md)
