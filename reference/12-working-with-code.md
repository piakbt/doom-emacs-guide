<a id="working-with-code"></a>

# Working with code


<a id="modules-for-languages"></a>

## Modules for languages

Out of the box Doom knows Emacs Lisp, shell scripts, Markdown and Org. For other languages, switch on a module under `:lang` in `init.el`, for example `python`, `(java +lsp)` or `javascript`, and run `doom sync`.

There are three levels of support:

1.  **The language module alone** gives colours, indentation and commands under <kbd>SPC m</kbd>.
2.  **With `+lsp` and the `:tools lsp` module** you get what IDEs have: exact completion, errors, renaming, code actions. You also need to install the *language server* of the language yourself. `doom doctor` and the documentation of the module tell you which one.
3.  **With `:tools debugger`** you can step through a program.


<a id="finding-definitions"></a>

## Finding definitions

These work with or without a language server; without one, Doom falls back to searching.

| Keys | What it does | Command |
|---|---|---|
| <kbd>g d</kbd>, <kbd>SPC c d</kbd> | Go to the definition | `+lookup/definition` |
| <kbd>g D</kbd>, <kbd>SPC c D</kbd> | Where it is used | `+lookup/references` |
| <kbd>g I</kbd>, <kbd>SPC c i</kbd> | Implementations | `+lookup/implementations` |
| <kbd>SPC c t</kbd> | Definition of its type | `+lookup/type-definition` |
| <kbd>K</kbd>, <kbd>SPC c k</kbd> | Documentation | `+lookup/documentation` |
| <kbd>SPC s o</kbd> | Look it up online | `+lookup/online` |
| <kbd>C-o</kbd> | Back |  |


<a id="errors"></a>

## Errors

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC c x</kbd> | List of errors | `+default/diagnostics` |
| <kbd>&#93; e</kbd> | Next error | `next-error` |
| <kbd>&#91; e</kbd> | Previous error | `previous-error` |

Doom finds errors with programs that must be installed separately, such as `shellcheck` for shell scripts. If nothing is ever underlined, the program is missing: run `flycheck-verify-setup` to see which.


<a id="running-code"></a>

## Running code

| Keys | What it does | Command |
|---|---|---|
| <kbd>g r</kbd> | Run a target, for example <kbd>g r i p</kbd> | `+eval:region` |
| <kbd>g R</kbd> | Run the whole buffer | `+eval/buffer` |
| <kbd>SPC c e</kbd> | Run the selection, or the buffer | `+eval/buffer-or-region` |
| <kbd>SPC c E</kbd> | Run the selection and put the result in its place | `+eval:replace-region` |
| <kbd>SPC o r</kbd> | Open an interactive shell of the language | `+eval/open-repl-other-window` |
| <kbd>SPC c s</kbd> | Send the selection there | `+eval/buffer-or-region-in-repl` |


<a id="compiling-and-testing"></a>

## Compiling and testing

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC c c</kbd> | Run a build command in this folder | `compile` |
| <kbd>SPC c C</kbd> | Run it again | `recompile` |
| <kbd>SPC p c</kbd> | Build in the project root | `projectile-compile-project` |
| <kbd>SPC p T</kbd> | Test | `projectile-test-project` |

The output opens in a popup. File names with line numbers in it are links: <kbd>RET</kbd> follows one, <kbd>&#93; e</kbd> walks through them from your code, and <kbd>g r</kbd> in the panel runs the command again.


<a id="formatting"></a>

## Formatting

This needs the `:editor format` module. With `(format +onsave)` files are formatted when saved.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC c f</kbd> | Format the buffer or the selection | `+format/region-or-buffer` |
| <kbd>g Q</kbd> | Format a target | `+format:region` |

`:w` formats and saves; to save without formatting, use <kbd>SPC u SPC f s</kbd>.


<a id="language-server-keys"></a>

## Language server keys

With `(lsp +eglot)` in `:tools`, a `+lsp` flag on your language, and the server installed:

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC c a</kbd> | Suggested fixes and refactorings | `eglot-code-actions` |
| <kbd>SPC c r</kbd> | Rename everywhere | `eglot-rename` |
| <kbd>SPC c j</kbd> | Find a symbol in the project | `consult-eglot-symbols` |

Without `+eglot`, Doom uses another client, lsp-mode, with the same keys and more commands under <kbd>SPC c l</kbd>.

---

[← Completion and snippets](11-completion-and-snippets.md) · [Contents](README.md) · [Dired, the file manager →](13-dired-the-file-manager.md)
