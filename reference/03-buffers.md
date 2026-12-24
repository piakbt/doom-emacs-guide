<a id="buffers"></a>

# Buffers


<a id="how-buffers-behave-in-doom"></a>

## How buffers behave in Doom

-   <kbd>SPC ,</kbd> shows the buffers of the current workspace only. <kbd>SPC &#60;</kbd> shows all of them. When you choose a buffer from another workspace, it joins the current one as well.
-   Buffers whose names are wrapped in asterisks, such as `*Messages*`, do not belong to a file. Doom calls the others *real* buffers, and commands like <kbd>SPC b O</kbd> care about real ones.
-   When the last real buffer of a workspace is closed, the dashboard appears.
-   Two files with the same name are told apart by a suffix, such as `README.md<2>`.


<a id="switching"></a>

## Switching

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC ,</kbd>, <kbd>SPC b b</kbd> | Choose a buffer of this workspace | `persp-switch-to-buffer` |
| <kbd>SPC &#60;</kbd>, <kbd>SPC b B</kbd> | Choose from all buffers | `switch-to-buffer` |
| <kbd>SPC &#96;</kbd>, <kbd>SPC b l</kbd> | Back to the previous buffer | `evil-switch-to-windows-last-buffer` |
| <kbd>&#93; b</kbd>, <kbd>SPC b &#93;</kbd>, <kbd>SPC b n</kbd> | Next buffer | `next-buffer` |
| <kbd>&#91; b</kbd>, <kbd>SPC b &#91;</kbd>, <kbd>SPC b p</kbd> | Previous buffer | `previous-buffer` |
| <kbd>SPC p b</kbd> | Choose a buffer of this project | `projectile-switch-to-buffer` |
| <kbd>SPC b i</kbd> | Open the list of buffers as a buffer | `ibuffer` |


<a id="closing"></a>

## Closing

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC b k</kbd>, <kbd>SPC b d</kbd>, <kbd>z x</kbd> | Close the buffer, keep the window | `kill-current-buffer` |
| <kbd>Z X</kbd> | Save and close it | `doom/save-and-kill-buffer` |
| <kbd>SPC b O</kbd> | Close all others | `doom/kill-other-buffers` |
| <kbd>SPC b Z</kbd> | Close all that are not visible | `doom/kill-buried-buffers` |
| <kbd>SPC b K</kbd> | Close all | `doom/kill-all-buffers` |
| <kbd>SPC p k</kbd> | Close all of this project | `projectile-kill-buffers` |
| <kbd>SPC b z</kbd> | Hide it, without closing | `bury-buffer` |

There is no need to tidy up all the time. Open buffers cost next to nothing, and workspaces keep the lists short. In Emacs *kill* simply means close.


<a id="creating-and-copying"></a>

## Creating and copying

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC b N</kbd> | New empty buffer | `evil-buffer-new` |
| <kbd>SPC x</kbd> | Scratch buffer as a popup | `doom/toggle-scratch-buffer` |
| <kbd>SPC b X</kbd> | Scratch buffer in this window | `doom/switch-to-scratch-buffer` |
| <kbd>SPC p x</kbd> | Scratch buffer that belongs to the project | `doom/toggle-project-scratch-buffer` |
| <kbd>SPC b c</kbd> | Second view of the same text, with its own folding | `clone-indirect-buffer` |
| <kbd>SPC b R</kbd> | Rename the buffer (not the file) | `rename-buffer` |
| <kbd>SPC b y</kbd> | Copy the whole text to the clipboard | `+default/yank-buffer-contents` |

The text of the scratch buffer is kept between sessions.


<a id="showing-only-a-part"></a>

## Showing only a part

*Narrowing* hides everything except the part you are working on. Commands such as search and replace then stay inside it.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC b -</kbd> | Narrow to the selection or function; again to widen | `doom/toggle-narrow-buffer` |
| <kbd>z n</kbd> | Narrow to a target, for example <kbd>z n i p</kbd> for a paragraph | `+evil:narrow-buffer` |
| <kbd>z N</kbd> | Show everything again | `doom/widen-indirectly-narrowed-buffer` |

If half of a file seems to be missing, it is probably narrowed. Press <kbd>SPC b -</kbd>.


<a id="the-buffer-list"></a>

## The buffer list

<kbd>SPC b i</kbd> opens Ibuffer, where you mark many buffers and act on them. With the `:emacs ibuffer` module the list is grouped by project, and <kbd>SPC b I</kbd> shows the current workspace only.

| Keys | What it does | Command |
|---|---|---|
| <kbd>m</kbd>, <kbd>u</kbd> | Mark, unmark |  |
| <kbd>d</kbd> | Flag for closing | `ibuffer-mark-for-delete` |
| <kbd>x</kbd> | Close the flagged ones | `ibuffer-do-kill-on-deletion-marks` |
| <kbd>RET</kbd> | Go to the buffer | `ibuffer-visit-buffer` |
| <kbd>q</kbd> | Leave | `quit-window` |

---

[← Files](02-files.md) · [Contents](README.md) · [Windows →](04-windows.md)
