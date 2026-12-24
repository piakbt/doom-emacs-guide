<a id="completion-and-snippets"></a>

# Completion and snippets


<a id="completion-while-typing"></a>

## Completion while typing

In a graphical window, suggestions appear after you have typed two characters.

| Keys | What it does |
|---|---|
| <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> | ask for suggestions now |
| <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup>, <kbd class="i" title="Insert state">C-p</kbd><sup>i</sup> | next, previous; without a list: complete from words in open buffers |
| <kbd class="i" title="Insert state">RET</kbd><sup>i</sup> | accept the selected one; if you selected none, a new line |
| <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> in the list | add a separator, then type more to filter in any order |
| <kbd class="i" title="Insert state">C-h</kbd><sup>i</sup> in the list | documentation of the selected one |
| <kbd class="i" title="Insert state">C-g</kbd><sup>i</sup> | close the list |

You can also ask for a certain kind:

| Keys | Completes | Command |
|---|---|---|
| <kbd class="i" title="Insert state">C-x C-f</kbd><sup>i</sup> | file names | `cape-file` |
| <kbd class="i" title="Insert state">C-x C-l</kbd><sup>i</sup> | whole lines | `cape-line` |
| <kbd class="i" title="Insert state">C-x C-n</kbd><sup>i</sup> | words from buffers | `cape-dabbrev` |
| <kbd class="i" title="Insert state">C-x C-k</kbd><sup>i</sup> | keywords of the language | `cape-keyword` |
| <kbd class="i" title="Insert state">C-x C-s</kbd><sup>i</sup> | snippets | `yasnippet-capf` |

Where the suggestions come from depends on the language. With the `:tools lsp` module they come from a language server and are much smarter. In a terminal, lists that pop up at the cursor need the `:os tty` module, or an Emacs that can draw them there (version 31).


<a id="snippets"></a>

## Snippets

A snippet is a template with a short name. Type the name in Insert state, press <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup>, and it expands; <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> goes on to the next field and <kbd class="i" title="Insert state">S-TAB</kbd><sup>i</sup> back.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC i s</kbd> | Choose a snippet from a list |  |

Commands without keys: `+snippets/new` writes a new snippet for this kind of file, `+snippets/edit` changes one, `+snippets/find` finds one. Your own are kept in `snippets/` in your configuration folder. New files of many kinds are also filled in from a template, such as the first line of a shell script.


<a id="inserting-things"></a>

## Inserting things

| Keys | What it inserts | Command |
|---|---|---|
| <kbd>SPC i e</kbd> | an emoji | `emoji-search` |
| <kbd>SPC i u</kbd> | any Unicode character, by its name | `insert-char` |
| <kbd>SPC i f</kbd> | the name of the current file | `+default/insert-file-path` |

---

[← Editing text](10-editing-text.md) · [Contents](README.md) · [Working with code →](12-working-with-code.md)
