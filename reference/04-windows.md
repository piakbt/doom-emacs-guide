<a id="windows"></a>

# Windows


<a id="how-windows-behave-in-doom"></a>

## How windows behave in Doom

-   All window keys are available under two prefixes: <kbd>C-w</kbd> and <kbd>SPC w</kbd>. The tables show <kbd>C-w</kbd>. In the minibuffer and in Insert state <kbd class="i" title="Insert state">C-w</kbd><sup>i</sup> deletes a word instead.
-   A new split shows the same buffer. <kbd>C-w s</kbd> and <kbd>C-w v</kbd> leave you in the original window, their capital forms take you to the new one.
-   Every change of layout can be undone with <kbd>C-w u</kbd>, so experiment freely.
-   Closing the last window of a workspace with <kbd>C-w c</kbd> deletes that workspace and closes its buffers.


<a id="splitting-and-closing"></a>

## Splitting and closing

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-w v</kbd> | Split left and right | `evil-window-vsplit` |
| <kbd>C-w s</kbd> | Split top and bottom | `evil-window-split` |
| <kbd>C-w V</kbd> | Split left and right, and go there | `+evil/window-vsplit-and-follow` |
| <kbd>C-w S</kbd> | Split top and bottom, and go there | `+evil/window-split-and-follow` |
| <kbd>C-w n</kbd> | New window with an empty buffer | `evil-window-new` |
| <kbd>C-w f</kbd> | Open the file under the cursor in another window | `ffap-other-window` |
| <kbd>C-w c</kbd>, <kbd>C-w d</kbd> | Close this window | `evil-window-delete` |
| <kbd>C-w C-o</kbd> | Close all other windows | `delete-other-windows` |
| <kbd>C-w q</kbd> | Like `:q` in Vim: close, and quit Emacs if it is the last one | `evil-quit` |


<a id="moving-between-windows"></a>

## Moving between windows

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-w h</kbd> | Go left | `evil-window-left` |
| <kbd>C-w j</kbd> | Go down | `evil-window-down` |
| <kbd>C-w k</kbd> | Go up | `evil-window-up` |
| <kbd>C-w l</kbd> | Go right | `evil-window-right` |
| <kbd>C-w w</kbd> | Next window | `evil-window-next` |
| <kbd>C-w W</kbd> | Previous window | `evil-window-prev` |
| <kbd>C-w p</kbd> | Back to the last window | `evil-window-mru` |
| <kbd>C-w t</kbd>, <kbd>C-w b</kbd> | Top left, bottom right |  |

These also reach popups: <kbd>C-w j</kbd> goes down into a panel at the bottom.


<a id="rearranging"></a>

## Rearranging

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-w H</kbd> | Swap with the window on the left | `+evil/window-move-left` |
| <kbd>C-w J</kbd> | Swap with the window below | `+evil/window-move-down` |
| <kbd>C-w K</kbd> | Swap with the window above | `+evil/window-move-up` |
| <kbd>C-w L</kbd> | Swap with the window on the right | `+evil/window-move-right` |
| <kbd>C-w r</kbd>, <kbd>C-w R</kbd> | Rotate all windows forwards, backwards |  |
| <kbd>C-w x</kbd> | Exchange with the next window | `evil-window-exchange` |
| <kbd>C-w T</kbd> | Move the window out into its own frame | `tear-off-window` |
| <kbd>C-w u</kbd> | Undo the last change of layout | `winner-undo` |
| <kbd>C-w C-r</kbd> | Redo it | `winner-redo` |


<a id="sizes"></a>

## Sizes

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-w =</kbd> | Make all equal | `balance-windows` |
| <kbd>C-w m m</kbd> | Only this window; <kbd>C-w u</kbd> restores | `doom/window-maximize-buffer` |
| <kbd>C-w m v</kbd> | Full height | `doom/window-maximize-vertically` |
| <kbd>C-w m s</kbd> | Full width | `doom/window-maximize-horizontally` |
| <kbd>C-w o</kbd> | As large as possible, others stay visible | `doom/window-enlargen` |
| <kbd>C-w &#62;</kbd> | Wider | `evil-window-increase-width` |
| <kbd>C-w &#60;</kbd> | Narrower | `evil-window-decrease-width` |
| <kbd>C-w +</kbd> | Taller | `evil-window-increase-height` |
| <kbd>C-w -</kbd> | Shorter | `evil-window-decrease-height` |

Counts help here: <kbd>10 C-w &#62;</kbd> makes the window ten columns wider. <kbd>C-w o</kbd> is a common surprise for Vim users: in Vim it closes the others, which in Doom is <kbd>C-w C-o</kbd>.


<a id="picking-a-window-by-letter"></a>

## Picking a window by letter

With many windows, enable the `:ui window-select` module. <kbd>C-w C-w</kbd> then shows a letter in each window, and pressing the letter takes you there. With only two windows it just switches.


<a id="frames"></a>

## Frames

A frame is a separate window of your operating system, useful with two monitors. A new frame gets a new workspace.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC o f</kbd> | New frame | `make-frame` |
| <kbd>SPC o F</kbd> | Choose a frame by name | `select-frame-by-name` |
| <kbd>&#93; F</kbd> | Next frame | `+evil/next-frame` |
| <kbd>&#91; F</kbd> | Previous frame | `+evil/previous-frame` |
| <kbd>SPC q f</kbd> | Close this frame | `delete-frame` |
| <kbd>SPC t F</kbd> | Full screen | `toggle-frame-fullscreen` |

---

[← Buffers](03-buffers.md) · [Contents](README.md) · [Panels and popups →](05-panels-and-popups.md)
