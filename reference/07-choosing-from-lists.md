<a id="choosing-from-lists"></a>

# Choosing from lists


<a id="the-prompt"></a>

## The prompt

Every list in Doom looks and works the same, because one package, Vertico, draws them all. Type words in any order; candidates that contain all of them stay.

| You type | It matches |
|---|---|
| `foo bar` | both, in any order |
| `^foo` | starting with foo |
| `foo$` | ending with foo |
| `!foo` | without foo |
| `=foo` | exactly foo, no regular expression |
| `~foo` | the letters f, o, o in this order, with gaps |


<a id="keys-in-the-prompt"></a>

## Keys in the prompt

| Keys | What it does | Command |
|---|---|---|
| <kbd>C-j</kbd>, <kbd>C-n</kbd> | Next candidate | `vertico-next` |
| <kbd>C-k</kbd>, <kbd>C-p</kbd> | Previous candidate | `vertico-previous` |
| <kbd>C-M-j</kbd> | Next group | `vertico-next-group` |
| <kbd>RET</kbd> | Take the highlighted candidate | `vertico-exit` |
| <kbd>M-RET</kbd> | Take exactly what you typed | `vertico-exit-input` |
| <kbd>TAB</kbd> | Copy the candidate into the prompt | `vertico-insert` |
| <kbd>C-SPC</kbd> | Preview the candidate | `+vertico/embark-preview` |
| <kbd>C-w</kbd> | Delete the word before the cursor | `doom/delete-backward-word` |
| <kbd>C-u</kbd> | Delete everything before the cursor | `evil-delete-back-to-indentation` |
| <kbd>M-p</kbd> | Earlier input | `previous-history-element` |
| <kbd>M-n</kbd> | Later input, or a guess from the cursor position | `next-history-element` |
| <kbd>C-;</kbd> | Actions for the candidate | `embark-act` |
| <kbd>C-c C-e</kbd> | Move all results into an editable buffer | `+vertico/embark-export-write` |
| <kbd>C-c C-;</kbd> | Move all results into a buffer | `embark-export` |
| <kbd>M-A</kbd> | More or less information next to candidates | `marginalia-cycle` |

In prompts for files, <kbd>C-l</kbd> enters the highlighted folder and <kbd>C-h</kbd> goes up. <kbd>C-x C-d</kbd> inserts another folder from a list of recent ones and projects.

<kbd>SPC '</kbd> reopens the last list with your input still in it.


<a id="actions-on-a-candidate"></a>

## Actions on a candidate

Embark is the right mouse button of the keyboard. With a list open, press <kbd>C-;</kbd>, and then a letter for what to do with the highlighted item, without choosing it. The panel shows what is possible. Useful ones:

| List of | After <kbd>C-;</kbd> |
|---|---|
| files | `d` delete, `r` rename, `c` copy, `o` open in another window, `g` Magit status there, `u` open as root |
| buffers | `k` close, `o` open in another window, `r` rename |
| commands | `h` help, `g` make a global key for it |
| anything | `w` copy its text, `i` insert it into your buffer, `E` export the list |

It also works outside of lists: <kbd>SPC a</kbd> acts on the word, link, file name or symbol under the cursor. Terminals cannot send <kbd>C-;</kbd>; there, <kbd>SPC a</kbd> is the way in for text under the cursor.

---

[← Workspaces and sessions](06-workspaces-and-sessions.md) · [Contents](README.md) · [Searching and jumping →](08-searching-and-jumping.md)
