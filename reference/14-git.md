<a id="git"></a>

# Git

Doom works with Git in two ways: signs and keys in your files for small things, and Magit for everything else.


<a id="in-a-file"></a>

## In a file

Coloured bars at the edge of the window show added, changed and removed lines since the last commit. *Hunk* is Git's word for one changed place.

| Keys | What it does | Command |
|---|---|---|
| <kbd>&#93; d</kbd>, <kbd>SPC g &#93;</kbd> | Next hunk | `+vc-gutter/next-hunk` |
| <kbd>&#91; d</kbd>, <kbd>SPC g &#91;</kbd> | Previous hunk | `+vc-gutter/previous-hunk` |
| <kbd>SPC g s</kbd> | Stage the hunk | `+vc-gutter/stage-hunk` |
| <kbd>SPC g r</kbd> | Revert the hunk | `+vc-gutter/save-and-revert-hunk` |
| <kbd>SPC g R</kbd> | Revert the whole file | `vc-revert` |
| <kbd>SPC g S</kbd> | Stage the file | `magit-file-stage` |
| <kbd>SPC g B</kbd> | Who wrote each line; <kbd>q</kbd> leaves | `magit-blame-addition` |
| <kbd>SPC g L</kbd> | History of this file | `magit-log-buffer-file` |
| <kbd>SPC g t</kbd> | Step through old versions | `git-timemachine-toggle` |
| <kbd>SPC g y</kbd> | Copy a link to this line on GitHub or similar | `+vc/git-link-kill` |
| <kbd>SPC g o o</kbd> | Open it in the browser | `+vc/git-link` |


<a id="opening-magit"></a>

## Opening Magit

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC g g</kbd> | Status of the repository | `magit-status` |
| <kbd>SPC g /</kbd> | Menu of all actions | `magit-dispatch` |
| <kbd>SPC g .</kbd> | Menu of actions for this file | `magit-file-dispatch` |
| <kbd>SPC g b</kbd> | Switch branch | `magit-branch-checkout` |
| <kbd>SPC g F</kbd> | Fetch | `magit-fetch` |
| <kbd>SPC g C</kbd> | Clone a repository | `magit-clone` |


<a id="in-the-status-buffer"></a>

## In the status buffer

Everything is a section that you can unfold and act on: a group of files, a file, a hunk, a commit. You can select a few lines with <kbd>V</kbd> and stage only those.

| Keys | What it does | Command |
|---|---|---|
| <kbd>TAB</kbd> | Unfold or fold | `magit-section-toggle` |
| <kbd>s</kbd> | Stage | `magit-stage` |
| <kbd>S</kbd> | Stage all files that Git knows | `magit-stage-modified` |
| <kbd>u</kbd> | Unstage |  |
| <kbd>x</kbd> | Discard; it asks first |  |
| <kbd>c</kbd> | Commit… | `magit-commit` |
| <kbd>b</kbd> | Branch… | `magit-branch` |
| <kbd>F</kbd> | Pull… | `magit-pull` |
| <kbd>f</kbd> | Fetch… | `magit-fetch` |
| <kbd>p</kbd> | Push… | `magit-push` |
| <kbd>l</kbd> | Log… | `magit-log` |
| <kbd>d</kbd> | Diff… | `magit-diff` |
| <kbd>m</kbd> | Merge… | `magit-merge` |
| <kbd>r</kbd> | Rebase… | `magit-rebase` |
| <kbd>Z</kbd> | Stash… | `magit-stash` |
| <kbd>A</kbd> | Cherry-pick… | `magit-cherry-pick` |
| <kbd>O</kbd> | Reset… | `magit-reset` |
| <kbd>g j</kbd> | Next section | `magit-section-forward-sibling` |
| <kbd>g k</kbd> | Previous section | `magit-section-backward-sibling` |
| <kbd>&#96;</kbd> | What Git really said: the output of its commands | `magit-process-buffer` |
| <kbd>g r</kbd> | Refresh | `magit-refresh` |
| <kbd>?</kbd> | All keys | `magit-dispatch` |
| <kbd>q</kbd> | Leave |  |

An ellipsis means that a panel with options opens first. The panel is the best way to learn: after <kbd>c</kbd>, for example, you see `c` for a new commit, `a` for adding to the last one and `w` for changing only its message.


<a id="writing-the-commit-message"></a>

## Writing the commit message

You are in Insert state right away. <kbd>Z Z</kbd> or <kbd>C-c C-c</kbd> commits, <kbd>Z Q</kbd> or <kbd>C-c C-k</kbd> cancels.


<a id="resolving-conflicts"></a>

## Resolving conflicts

Open the file from Magit's status. Doom notices the conflict markers and adds keys to the local leader menu:

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC m n</kbd> | Next conflict | `smerge-next` |
| <kbd>SPC m p</kbd> | Previous conflict | `smerge-prev` |
| <kbd>SPC m u</kbd> | Keep the upper version | `smerge-keep-upper` |
| <kbd>SPC m l</kbd> | Keep the lower version | `smerge-keep-lower` |
| <kbd>SPC m a</kbd> | Keep both | `smerge-keep-all` |

Or edit by hand. Then save, and stage the file in Magit.

---

[← Dired, the file manager](13-dired-the-file-manager.md) · [Contents](README.md) · [Terminals and commands →](15-terminals-and-commands.md)
