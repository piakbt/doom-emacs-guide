<a id="searching-and-jumping"></a>

# Searching and jumping


<a id="in-this-file"></a>

## In this file

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC s s</kbd>, <kbd>SPC s b</kbd> | List matching lines, with preview | `+default/search-buffer` |
| <kbd>SPC s S</kbd> | The same, starting with the symbol here | `+vertico/search-symbol-at-point` |
| <kbd>/</kbd> | Search forwards | `evil-ex-search-forward` |
| <kbd>?</kbd> | Search backwards | `evil-ex-search-backward` |
| <kbd>n</kbd> | Next match | `evil-ex-search-next` |
| <kbd>N</kbd> | Previous match | `evil-ex-search-previous` |
| <kbd>&#42;</kbd> | Next occurrence of the word here | `evil-ex-search-word-forward` |
| <kbd>SPC s i</kbd> | Go to a function, heading or variable | `imenu` |


<a id="in-many-files"></a>

## In many files

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC s p</kbd>, <kbd>SPC /</kbd> | Search the project | `+default/search-project` |
| <kbd>SPC &#42;</kbd> | Search the project for the symbol here | `+default/search-project-for-symbol-at-point` |
| <kbd>SPC s d</kbd> | Search the current folder | `+default/search-cwd` |
| <kbd>SPC s D</kbd> | Search another folder | `+default/search-other-cwd` |
| <kbd>SPC s P</kbd> | Search another project | `+default/search-other-project` |
| <kbd>SPC s B</kbd> | Search all open buffers |  |
| <kbd>SPC s I</kbd> | Go to a symbol in any open buffer | `consult-imenu-multi` |
| <kbd>SPC s e</kbd> | Search Doom's own source | `+default/search-emacsd` |

These use ripgrep. They include hidden files and leave out what `.gitignore` lists; <kbd>SPC u SPC s p</kbd> searches those as well. The prompt starts with a `#`, and what you type after it is searched for:

| In the prompt | Finds |
|---|---|
| `#error` | "error" |
| `#error file` | lines with both words, in any order |
| `#error#test` | "error", and then only results that contain "test" in the line or file name |
| `#error -g *.py` | "error" in Python files: everything after the first `-` goes to ripgrep as options |
| `#error -g !docs/` | "error" outside of the `docs` folder |


<a id="replacing"></a>

## Replacing

**In one file**, use the Vim command: `:%s/old/new/g` for the whole file, `:s/old/new/g` for the line, and with a selection <kbd class="v" title="Visual state">:</kbd><sup>v</sup> fills in the range for you. Matches are previewed while you type. Add `c` at the end to be asked about each one.

**In a project:**

1.  <kbd>SPC s p</kbd> and type what you look for.
2.  <kbd>C-c C-e</kbd> moves the results into an editable panel.
3.  Edit it like any text, by hand or with `:%s/old/new/g`.
4.  <kbd>Z Z</kbd> or <kbd>C-c C-c</kbd> writes all the changes to the files; <kbd>Z Q</kbd> or <kbd>C-c C-k</kbd> forgets them.

The files are saved at once, so commit your work before you start.

The same works for one file: <kbd>SPC s s</kbd>, then <kbd>C-c C-e</kbd>. There, each change goes into the file's buffer as you make it.


<a id="on-the-screen"></a>

## On the screen

| Keys | What it does | Command |
|---|---|---|
| <kbd>s</kbd>, <kbd>S</kbd> | Go to the next, previous pair of characters on this line |  |
| <kbd>f</kbd>, <kbd>t</kbd> | Go to, or just before, a character on this line |  |
| <kbd>;</kbd>, <kbd>,</kbd> | Repeat the jump forwards, backwards |  |
| <kbd>g s SPC</kbd> | Type some letters, then a label: anywhere on the screen |  |
| <kbd>g s s</kbd> | Type two letters, then a label | `evil-avy-goto-char-2` |
| <kbd>g s j</kbd>, <kbd>g s k</kbd> | A label for each line below, above |  |
| <kbd>g s w</kbd>, <kbd>g s b</kbd> | A label for each word after, before |  |
| <kbd>%</kbd> | The matching bracket | `evil-jump-item` |
| <kbd>SPC s l</kbd> | Open a visible link by label | `link-hint-open-link` |


<a id="next-and-previous-things"></a>

## Next and previous things

<kbd>&#93;</kbd> goes to the next one and <kbd>&#91;</kbd> to the previous one:

| Second key | Thing | Second key | Thing |
|---|---|---|---|
| <kbd>&#93; b</kbd> | buffer | <kbd>&#93; m</kbd> | start of a function |
| <kbd>&#93; f</kbd> | file in this folder | <kbd>&#93; M</kbd> | end of a function |
| <kbd>&#93; w</kbd> | workspace | <kbd>&#93; h</kbd> | heading |
| <kbd>&#93; d</kbd> | change against Git | <kbd>&#93; a</kbd> | argument |
| <kbd>&#93; e</kbd> | error or search result | <kbd>&#93; c</kbd> | comment |
| <kbd>&#93; t</kbd> | `TODO` comment | <kbd>&#93; s</kbd> | spelling mistake (`:checkers spell`) |


<a id="going-back"></a>

## Going back

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-o</kbd> | Back to where you were before a jump |  |
| <kbd>C-i</kbd> | Forward again |  |
| <kbd>SPC s j</kbd> | List of jumps | `evil-show-jumps` |
| <kbd>g ;</kbd> | Where you made the last change | `evil-goto-last-change` |
| <kbd>g i</kbd> | Where you typed last, in Insert state | `evil-insert-resume` |


<a id="marks-and-bookmarks"></a>

## Marks and bookmarks

A *mark* is a letter for a place: <kbd>m a</kbd> sets mark `a`, <kbd>&#96; a</kbd> returns to it, <kbd>' a</kbd> returns to its line, and <kbd>SPC s r</kbd> lists all marks. Small letters belong to one file, capital letters work across files.

A *bookmark* has a name and survives a restart.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC b m</kbd> | Set a bookmark here | `bookmark-set` |
| <kbd>SPC RET</kbd>, <kbd>SPC s m</kbd> | Jump to a bookmark | `bookmark-jump` |
| <kbd>SPC b M</kbd> | Delete one | `bookmark-delete` |

---

[← Choosing from lists](07-choosing-from-lists.md) · [Contents](README.md) · [Projects →](09-projects.md)
