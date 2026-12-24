<a id="panels-and-popups"></a>

# Panels and popups


<a id="what-a-popup-is"></a>

## What a popup is

Temporary buffers would ruin your layout if they opened in ordinary windows. Doom shows them in *popups* instead: windows attached to an edge of the frame. They are left out when you split, balance or cycle through windows, and closing one brings back the exact layout you had.

What becomes a popup is decided by the name of the buffer. By default these do:

| Panel | Opened by | Side and size | Gets the cursor | Closes with <kbd>ESC</kbd> |
|---|---|---|---|---|
| Help | <kbd>SPC h f</kbd> and others | bottom, 42% | yes | yes |
| Scratch | <kbd>SPC x</kbd> | bottom, 35% | yes | no |
| Messages | <kbd>SPC h e</kbd> | bottom, 30% | no | yes |
| Compilation output | <kbd>SPC c c</kbd> | bottom, 30% | no | yes |
| Terminal (optional module) | <kbd>SPC o t</kbd> | bottom, 35% | yes | no |
| Manual pages | `man` | bottom, 45% | yes | yes |
| Info manuals | <kbd>SPC h i</kbd> | bottom, 45% | yes | yes |
| Settings from `M-x customize` | `customize` | right, 50% | yes | no |
| Warnings | by themselves | bottom, 25% | no | yes |


<a id="working-with-popups"></a>

## Working with popups

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC &#126;</kbd>, <kbd>C-&#96;</kbd> | Hide the popups, or bring the last ones back | `+popup/toggle` |
| <kbd>C-&#126;</kbd> | Turn the popup into an ordinary window | `+popup/raise` |
| <kbd>C-x p</kbd> | Go to the next popup | `+popup/other` |
| <kbd>C-w j</kbd>, <kbd>C-w k</kbd> | Go into a bottom panel, and back |  |
| <kbd>q</kbd> | Close a help-like popup from inside |  |
| <kbd>ESC</kbd> | Close popups that allow it, from inside or outside. If it had something else to do first, such as leaving Insert state or clearing a search, press it again |  |

Terminals cannot send <kbd>C-&#96;</kbd> and <kbd>C-&#126;</kbd>. Use <kbd>SPC &#126;</kbd>, and <kbd>SPC :</kbd> with `popup raise`.

More commands without keys: `+popup/buffer` shows the current buffer as a popup, `+popup/close-all` closes all of them, and `+popup/diagnose` tells you which rule applies to the current buffer.


<a id="writing-your-own-rules"></a>

## Writing your own rules

Put rules into `config.el`. The first argument is a regular expression for the name of the buffer; buffers are listed with their names in <kbd>SPC &#60;</kbd>.

```emacs-lisp
;; Help on the right, 80 columns wide
(set-popup-rule! "^\\*\\([Hh]elp\\|Apropos\\)" :side 'right :size 80 :select t)

;; Compilation output: taller, and never closed by ESC
(set-popup-rule! "^\\*compilation" :size 0.4 :quit nil)

;; Leave this one alone: it opens in an ordinary window
(set-popup-rule! "^\\*info\\*$" :ignore t)
```

| Property | Values | Meaning |
|---|---|---|
| `:side` | `'bottom`, `'top`, `'left`, `'right` | which edge |
| `:size` | `0.3` or `20` | share of the frame, or lines / columns |
| `:select` | `t` or `nil` | whether the cursor goes there |
| `:quit` | `t`, `nil`, `'current`, `'other` | whether <kbd>ESC</kbd> closes it: always, never, only from inside, only from outside |
| `:ttl` | seconds, `0`, `nil` | when the closed buffer is deleted: after a while, at once, never |
| `:slot`, `:vslot` | numbers | position side by side, and stacking order |
| `:modeline` | `t` or `nil` | show the status line |
| `:ignore` | `t` | do not treat it as a popup |

The full description is one key away: <kbd>SPC h f</kbd>, `set-popup-rule!`.


<a id="the-file-tree"></a>

## The file tree

A permanent file tree needs a module; none is on by default. Choose one of these in `init.el`:

| Module | What it is |
|---|---|
| `:ui treemacs` | The richest one: projects, Git colours, mouse support |
| `:ui neotree` | A simple tree |
| `(dired +dirvish)` | Dired in a side panel: the same keys as the file manager you already know |

With any of them, <kbd>SPC o p</kbd> shows and hides the tree, and <kbd>SPC o P</kbd> finds the current file in it.


<a id="keys-in-treemacs"></a>

### Keys in Treemacs

| Keys | What it does | Command |
|---|---|---|
| <kbd>TAB</kbd> | Open or close a folder | `treemacs-TAB-action` |
| <kbd>RET</kbd>, <kbd>l</kbd> | Open the file or folder | `treemacs-RET-action` |
| <kbd>h</kbd> | Close the folder | `treemacs-COLLAPSE-action` |
| <kbd>o v</kbd>, <kbd>o s</kbd> | Open in a split to the right, below |  |
| <kbd>c f</kbd> | New file | `treemacs-create-file` |
| <kbd>c d</kbd> | New folder | `treemacs-create-dir` |
| <kbd>R</kbd> | Rename | `treemacs-rename-file` |
| <kbd>d</kbd> | Delete | `treemacs-delete-file` |
| <kbd>m</kbd> | Move | `treemacs-move-file` |
| <kbd>y a</kbd> | Copy the path | `treemacs-copy-absolute-path-at-point` |
| <kbd>t h</kbd> | Show hidden files | `treemacs-toggle-show-dotfiles` |
| <kbd>g r</kbd> | Refresh | `treemacs-refresh` |
| <kbd>?</kbd> | All keys | `treemacs-common-helpful-hydra` |
| <kbd>q</kbd> | Hide the tree | `treemacs-quit` |


<a id="other-panels"></a>

## Other panels

| Panel | Needs | Keys |
|---|---|---|
| Terminal | `:term vterm` or another one | <kbd>SPC o t</kbd>, see [Terminals](15-terminals-and-commands.md#terminals) |
| Tabs along the top | `:ui tabs` | <kbd>g t</kbd> and <kbd>g T</kbd> then switch tabs instead of workspaces |
| Miniature of the file | `:ui minimap` | <kbd>SPC t m</kbd> |
| Outline of the file as a list | nothing | <kbd>SPC s i</kbd> |
| Errors as a list | nothing | <kbd>SPC c x</kbd> |

---

[← Windows](04-windows.md) · [Contents](README.md) · [Workspaces and sessions →](06-workspaces-and-sessions.md)
