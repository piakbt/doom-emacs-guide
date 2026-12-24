<a id="if-you-come-from-another-editor"></a>

# If you come from another editor


<a id="from-vs-code-or-jetbrains"></a>

## From VS Code or JetBrains

| You want | In Doom |
|---|---|
| Command palette | <kbd>SPC :</kbd> |
| Go to file | <kbd>SPC SPC</kbd> |
| Search in all files | <kbd>SPC s p</kbd> |
| Replace in all files | <kbd>SPC s p</kbd>, <kbd>C-c C-e</kbd>, edit, <kbd>Z Z</kbd> |
| Go to symbol | <kbd>SPC s i</kbd> |
| Go to definition, and back | <kbd>g d</kbd>, <kbd>C-o</kbd> |
| Rename a symbol, quick fix | <kbd>SPC c r</kbd>, <kbd>SPC c a</kbd> with a language server |
| Switch to the last file | <kbd>SPC &#96;</kbd> |
| Side bar with files | <kbd>SPC o p</kbd> with `:ui treemacs`, or <kbd>SPC o -</kbd> |
| Terminal | <kbd>SPC o t</kbd> with `:term vterm` |
| Git panel | <kbd>SPC g g</kbd> |
| Toggle comment | <kbd>g c c</kbd> |
| Several projects in several windows | workspaces: <kbd>SPC p p</kbd>, <kbd>M-1</kbd> |
| Settings | <kbd>SPC f p</kbd> |


<a id="from-plain-emacs"></a>

## From plain Emacs

| Plain Emacs | In Doom |
|---|---|
| `C-x C-f` | <kbd>SPC f f</kbd> |
| `C-x C-s` | <kbd>SPC f s</kbd> |
| `C-x b` | <kbd>SPC ,</kbd> or <kbd>SPC &#60;</kbd> |
| `C-x k` | <kbd>SPC b k</kbd> |
| `C-x 1`, `C-x 2`, `C-x 3` | <kbd>C-w C-o</kbd>, <kbd>C-w s</kbd>, <kbd>C-w v</kbd> |
| `C-x o` | <kbd>C-w w</kbd> |
| `M-x` | <kbd>SPC :</kbd>, or <kbd>M-x</kbd> as before |
| `C-u` | <kbd>SPC u</kbd> |
| `C-h` | <kbd>SPC h</kbd>, or <kbd>C-h</kbd> as before |
| `C-c` of a mode | <kbd>SPC m</kbd>, and most `C-c` keys as before |


<a id="from-vim"></a>

## From Vim

| Vim | In Doom |
|---|---|
| `:e`, `:w`, `:q`, `:s` | the same |
| tabs | workspaces |
| `:ls`, `:b name` | <kbd>SPC ,</kbd> |
| `C-^` | <kbd>SPC &#96;</kbd>, and <kbd>C-&#94;</kbd> works as well |
| `:make`, quickfix list | <kbd>SPC c c</kbd>, <kbd>&#93; e</kbd> |
| `.vimrc` | `config.el` |
| plugins for surround, comments, easymotion | already there |

---

[← Troubleshooting](22-troubleshooting.md) · [Contents](README.md) · [Appendix: the complete leader menu →](24-appendix-the-complete-leader-menu.md)
