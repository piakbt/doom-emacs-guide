<a id="files"></a>

# Files


<a id="opening"></a>

## Opening

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC f f</kbd>, <kbd>SPC .</kbd> | Open a file by path | `find-file` |
| <kbd>SPC SPC</kbd>, <kbd>SPC p f</kbd> | Open a file of this project | `projectile-find-file` |
| <kbd>SPC f r</kbd> | Open a recent file | `recentf-open-files` |
| <kbd>SPC f F</kbd> | Search for a file below the current folder | `+default/find-file-under-here` |
| <kbd>SPC p F</kbd> | Open a file of another project | `doom/find-file-in-other-project` |
| <kbd>SPC f d</kbd> | Open a folder in Dired | `+default/dired` |
| <kbd>SPC f l</kbd> | Find a file anywhere on the computer, by its name | `locate` |
| <kbd>SPC f p</kbd> | Open a file of your configuration | `doom/find-file-in-private-config` |
| <kbd>SPC f u</kbd> | Open a file as root | `doom/sudo-find-file` |
| <kbd>g f</kbd> | Open the file whose name is under the cursor | `+lookup/file` |

Paths have a few shortcuts. A `~/` typed in the middle of the prompt starts again from your home folder, and a `//` starts again from the root. `/ssh:user@host:/path` opens a file on another machine, and afterwards saving, searching and Git work there too.

A name that does not exist creates a new buffer. The file appears on disk when you save. If the folder does not exist either, Doom offers to create it.


<a id="saving"></a>

## Saving

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC f s</kbd>, <kbd>SPC b s</kbd> | Save | `basic-save-buffer` |
| <kbd>SPC f S</kbd> | Save under another name | `write-file` |
| <kbd>SPC b S</kbd> | Save all buffers | `evil-write-all` |
| <kbd>SPC p s</kbd> | Save all buffers of the project | `projectile-save-project-buffers` |
| <kbd>SPC b u</kbd> | Save this buffer as root | `doom/sudo-save-buffer` |
| <kbd>SPC b r</kbd> | Throw away unsaved changes, read the file again | `revert-buffer` |

`:w`, `:wq` and `:e!` work as in Vim. Two things happen by themselves on saving: trailing spaces are removed from the lines you touched, and a missing newline at the end of the file is added.

Doom writes no `file~` backups next to your files. It does keep a copy of unsaved text in its own cache folder; after a crash, open the file and run `recover-this-file`.


<a id="the-file-you-are-in"></a>

## The file you are in

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC f R</kbd> | Rename or move it | `doom/move-this-file` |
| <kbd>SPC f C</kbd> | Copy it | `doom/copy-this-file` |
| <kbd>SPC f D</kbd> | Delete it | `doom/delete-this-file` |
| <kbd>SPC f y</kbd> | Copy its path to the clipboard | `+default/yank-buffer-path` |
| <kbd>SPC f Y</kbd> | Copy its path relative to the project | `+default/yank-buffer-path-relative-to-project` |
| <kbd>SPC f U</kbd> | Reopen it as root | `doom/sudo-this-file` |
| <kbd>SPC p o</kbd> | Go to its sibling, such as a header or a test | `find-sibling-file` |
| <kbd>&#93; f</kbd> | Next file in the same folder | `+evil/next-file` |
| <kbd>&#91; f</kbd> | Previous file in the same folder | `+evil/previous-file` |
| <kbd>SPC o -</kbd> | Show it in Dired | `dired-jump` |

To work with several files at once, see [Dired](13-dired-the-file-manager.md#dired-the-file-manager).

---

[← Finding your way](01-finding-your-way.md) · [Contents](README.md) · [Buffers →](03-buffers.md)
