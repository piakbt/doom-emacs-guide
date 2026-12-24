<a id="terminals-and-commands"></a>

# Terminals and commands


<a id="one-command"></a>

## One command

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC p !</kbd> | Run in the project root and show the output | `projectile-run-shell-command-in-root` |
| <kbd>SPC p &#38;</kbd> | The same in the background | `projectile-run-async-shell-command-in-root` |
| <kbd>SPC c c</kbd> | Run as a build, with links to errors | `compile` |

`:!command` works as in Vim, and `:r !command` inserts the output.


<a id="terminals"></a>

## Terminals

A terminal inside Emacs needs one of the modules under `:term`:

| Module | What it is |
|---|---|
| `vterm` | A full terminal, fast enough for `htop` or `vim`. It is compiled on first use and needs `cmake`, a C compiler and an Emacs with module support |
| `ghostel` | A newer full terminal |
| `eshell` | A shell written in Emacs Lisp; works everywhere, also on Windows |
| `shell`, `term` | Simpler ones without extra requirements |

| Keys | What it does |
|---|---|
| <kbd>SPC o t</kbd> | show or hide the terminal as a popup; there is one per workspace |
| <kbd>SPC o T</kbd> | open one in the current window |
| <kbd>SPC o e</kbd>, <kbd>SPC o E</kbd> | the same for Eshell |

In a terminal, type in Insert state. <kbd>ESC</kbd> brings you to Normal state, where you can move, search and copy as in any buffer; <kbd>i</kbd> returns to the prompt.

---

[← Git](14-git.md) · [Contents](README.md) · [Notes and Org →](16-notes-and-org.md)
