<a id="appearance-and-toggles"></a>

# Appearance and toggles


<a id="switching-things-on-and-off"></a>

## Switching things on and off

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC t l</kbd> | Line numbers: normal, relative, none | `doom/toggle-line-numbers` |
| <kbd>SPC t w</kbd> | Wrap long lines | `visual-line-mode` |
| <kbd>SPC t r</kbd> | Read only | `read-only-mode` |
| <kbd>SPC t b</kbd> | Big font, for presentations | `doom-big-font-mode` |
| <kbd>SPC t F</kbd> | Full screen | `toggle-frame-fullscreen` |
| <kbd>SPC t c</kbd> | A line at the maximum width of text | `global-display-fill-column-indicator-mode` |
| <kbd>SPC t I</kbd> | Indent with tabs or spaces | `doom/toggle-indent-style` |
| <kbd>SPC t f</kbd> | Error checking | `flycheck-mode` |
| <kbd>SPC t d</kbd> | Git marks at the edge | `diff-hl-mode` |

These last until you close the buffer or Emacs. To make something permanent, set it in [your configuration](20-configuration.md#configuration). More toggles come with modules: `:ui zen` for distraction-free writing (<kbd>SPC t z</kbd>), `:checkers spell` for spelling (<kbd>SPC t s</kbd>), `:ui indent-guides` (<kbd>SPC t i</kbd>).


<a id="size-of-the-text"></a>

## Size of the text

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-=</kbd> | Larger, in this buffer | `text-scale-increase` |
| <kbd>C--</kbd> | Smaller, in this buffer | `text-scale-decrease` |
| <kbd>M-C-=</kbd> | Larger everywhere | `doom/increase-font-size` |
| <kbd>M-C--</kbd> | Smaller everywhere | `doom/decrease-font-size` |
| <kbd>C-+</kbd> | Back to normal | `doom/reset-font-size` |


<a id="themes"></a>

## Themes

<kbd>SPC h t</kbd> tries a theme until the next restart. Set `doom-theme` in `config.el` to keep it.


<a id="on-a-mac"></a>

## On a Mac

Besides the keys in this book, the usual ones work: Command with <kbd>c</kbd>, <kbd>v</kbd>, <kbd>x</kbd>, <kbd>z</kbd>, <kbd>s</kbd>, <kbd>a</kbd> and <kbd>f</kbd>. Command with a digit goes to a workspace, Command with <kbd>t</kbd> makes a new one, Command with <kbd>w</kbd> closes the window, Command with <kbd>+</kbd> and <kbd>-</kbd> changes the size of the text. `M-` is the Option key.

---

[← Notes and Org](16-notes-and-org.md) · [Contents](README.md) · [Help →](18-help.md)
