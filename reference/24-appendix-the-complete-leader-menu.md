<a id="appendix-the-complete-leader-menu"></a>

# Appendix: the complete leader menu

This is the whole menu as Doom builds it, read out of a running Emacs. An entry with a module in the last column does nothing, or is missing, until you enable that module in `init.el`. Windows (<kbd>SPC w</kbd>) and help (<kbd>SPC h</kbd>) are covered in full in their chapters [Windows](04-windows.md#windows) and [Help](18-help.md#help).


<a id="menu-first-level"></a>

## Menu: First level

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC '</kbd> | Resume last search | `vertico-repeat` |
| <kbd>SPC &#42;</kbd> | Search for symbol in project | `+default/search-project-for-symbol-at-point` |
| <kbd>SPC ,</kbd> | Switch workspace buffer | `persp-switch-to-buffer` |
| <kbd>SPC .</kbd> | Find file | `find-file` |
| <kbd>SPC /</kbd> | Search project | `+default/search-project` |
| <kbd>SPC :</kbd> | M-x | `execute-extended-command` |
| <kbd>SPC ;</kbd> | Eval expression | `pp-eval-expression` |
| <kbd>SPC &#60;</kbd> | Switch buffer | `switch-to-buffer` |
| <kbd>SPC &#96;</kbd> | Switch to last buffer | `evil-switch-to-windows-last-buffer` |
| <kbd>SPC a</kbd> | Actions | `embark-act` |
| <kbd>SPC RET</kbd> | Jump to bookmark | `bookmark-jump` |
| <kbd>SPC SPC</kbd> | Find file in project | `projectile-find-file` |
| <kbd>SPC u</kbd> | Universal argument | `universal-argument` |
| <kbd>SPC X</kbd> | Org Capture | `org-capture` |
| <kbd>SPC x</kbd> | Toggle scratch buffer | `doom/toggle-scratch-buffer` |
| <kbd>SPC &#126;</kbd> | Toggle last popup | `+popup/toggle` |


<a id="menu-workspaces-spc-tab"></a>

## Menu: Workspaces (SPC TAB)

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC TAB .</kbd> | Switch workspace | `+workspace/switch-to` |
| <kbd>SPC TAB 0</kbd> | Switch to final workspace | `+workspace/switch-to-final` |
| <kbd>SPC TAB 1</kbd> | Switch to 1st workspace | `+workspace/switch-to-0` |
| <kbd>SPC TAB 2</kbd> | Switch to 2nd workspace | `+workspace/switch-to-1` |
| <kbd>SPC TAB 3</kbd> | Switch to 3rd workspace | `+workspace/switch-to-2` |
| <kbd>SPC TAB 4</kbd> | Switch to 4th workspace | `+workspace/switch-to-3` |
| <kbd>SPC TAB 5</kbd> | Switch to 5th workspace | `+workspace/switch-to-4` |
| <kbd>SPC TAB 6</kbd> | Switch to 6th workspace | `+workspace/switch-to-5` |
| <kbd>SPC TAB 7</kbd> | Switch to 7th workspace | `+workspace/switch-to-6` |
| <kbd>SPC TAB 8</kbd> | Switch to 8th workspace | `+workspace/switch-to-7` |
| <kbd>SPC TAB 9</kbd> | Switch to 9th workspace | `+workspace/switch-to-8` |
| <kbd>SPC TAB &#91;</kbd> | Previous workspace | `+workspace/switch-left` |
| <kbd>SPC TAB &#93;</kbd> | Next workspace | `+workspace/switch-right` |
| <kbd>SPC TAB &#96;</kbd> | Switch to last workspace | `+workspace/other` |
| <kbd>SPC TAB D</kbd> | Delete saved workspace | `+workspace/delete` |
| <kbd>SPC TAB d</kbd> | Kill this workspace | `+workspace/kill` |
| <kbd>SPC TAB l</kbd> | Load workspace from file | `+workspace/load` |
| <kbd>SPC TAB N</kbd> | New named workspace | `+workspace/new-named` |
| <kbd>SPC TAB n</kbd> | New workspace | `+workspace/new` |
| <kbd>SPC TAB R</kbd> | Restore last session | `+workspace/restore-last-session` |
| <kbd>SPC TAB r</kbd> | Rename workspace | `+workspace/rename` |
| <kbd>SPC TAB s</kbd> | Save workspace to file | `+workspace/save` |
| <kbd>SPC TAB TAB</kbd> | Display tab bar | `+workspace/display` |
| <kbd>SPC TAB x</kbd> | Kill session | `+workspace/kill-session` |


<a id="menu-buffers-spc-b"></a>

## Menu: Buffers (SPC b)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC b -</kbd> | Toggle narrowing |  | `doom/toggle-narrow-buffer` |
| <kbd>SPC b &#91;</kbd> | Previous buffer |  | `previous-buffer` |
| <kbd>SPC b &#93;</kbd> | Next buffer |  | `next-buffer` |
| <kbd>SPC b B</kbd> | Switch buffer |  | `switch-to-buffer` |
| <kbd>SPC b b</kbd> | Switch workspace buffer |  | `persp-switch-to-buffer` |
| <kbd>SPC b C</kbd> | Clone buffer other window |  | `clone-indirect-buffer-other-window` |
| <kbd>SPC b c</kbd> | Clone buffer |  | `clone-indirect-buffer` |
| <kbd>SPC b d</kbd> | Kill buffer |  | `kill-current-buffer` |
| <kbd>SPC b I</kbd> | ibuffer workspace | `:emacs ibuffer` | `+ibuffer/open-for-current-workspace` |
| <kbd>SPC b i</kbd> | ibuffer |  | `ibuffer` |
| <kbd>SPC b K</kbd> | Kill all buffers |  | `doom/kill-all-buffers` |
| <kbd>SPC b k</kbd> | Kill buffer |  | `kill-current-buffer` |
| <kbd>SPC b l</kbd> | Switch to last buffer |  | `evil-switch-to-windows-last-buffer` |
| <kbd>SPC b M</kbd> | Delete bookmark |  | `bookmark-delete` |
| <kbd>SPC b m</kbd> | Set bookmark |  | `bookmark-set` |
| <kbd>SPC b N</kbd> | New empty buffer |  | `evil-buffer-new` |
| <kbd>SPC b n</kbd> | Next buffer |  | `next-buffer` |
| <kbd>SPC b O</kbd> | Kill other buffers |  | `doom/kill-other-buffers` |
| <kbd>SPC b p</kbd> | Previous buffer |  | `previous-buffer` |
| <kbd>SPC b R</kbd> | Rename buffer |  | `rename-buffer` |
| <kbd>SPC b r</kbd> | Revert buffer |  | `revert-buffer` |
| <kbd>SPC b S</kbd> | Save all buffers |  | `evil-write-all` |
| <kbd>SPC b s</kbd> | Save buffer |  | `basic-save-buffer` |
| <kbd>SPC b u</kbd> | Save buffer as root |  | `doom/sudo-save-buffer` |
| <kbd>SPC b X</kbd> | Switch to scratch buffer |  | `doom/switch-to-scratch-buffer` |
| <kbd>SPC b x</kbd> | Pop up scratch buffer |  | `doom/open-scratch-buffer` |
| <kbd>SPC b y</kbd> | Yank buffer |  | `+default/yank-buffer-contents` |
| <kbd>SPC b Z</kbd> | Kill buried buffers |  | `doom/kill-buried-buffers` |
| <kbd>SPC b z</kbd> | Bury buffer |  | `bury-buffer` |


<a id="menu-code-spc-c"></a>

## Menu: Code (SPC c)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC c a</kbd> | LSP Execute code action | `:tools lsp` | `eglot-code-actions` |
| <kbd>SPC c C</kbd> | Recompile |  | `recompile` |
| <kbd>SPC c c</kbd> | Compile |  | `compile` |
| <kbd>SPC c D</kbd> | Jump to references |  | `+lookup/references` |
| <kbd>SPC c d</kbd> | Jump to definition |  | `+lookup/definition` |
| <kbd>SPC c E</kbd> | Evaluate & replace region |  | `+eval:replace-region` |
| <kbd>SPC c e</kbd> | Evaluate buffer/region |  | `+eval/buffer-or-region` |
| <kbd>SPC c f</kbd> | Format buffer/region | `:editor format` | `+format/region-or-buffer` |
| <kbd>SPC c i</kbd> | Find implementations |  | `+lookup/implementations` |
| <kbd>SPC c j</kbd> | Jump to symbol in current workspace | `:tools lsp` | `consult-eglot-symbols` |
| <kbd>SPC c k</kbd> | Jump to documentation |  | `+lookup/documentation` |
| <kbd>SPC c r</kbd> | LSP Rename | `:tools lsp` | `eglot-rename` |
| <kbd>SPC c s</kbd> | Send buffer/region to repl |  | `+eval/buffer-or-region-in-repl` |
| <kbd>SPC c t</kbd> | Find type definition |  | `+lookup/type-definition` |
| <kbd>SPC c W</kbd> | Delete trailing newlines |  | `doom/delete-trailing-newlines` |
| <kbd>SPC c w</kbd> | Delete trailing whitespace |  | `delete-trailing-whitespace` |
| <kbd>SPC c x</kbd> | List errors |  | `+default/diagnostics` |


<a id="menu-debugger-spc-d"></a>

## Menu: Debugger (SPC d)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC d &#60;</kbd> | Stack select up | `:tools debugger` | `dape-stack-select-up` |
| <kbd>SPC d &#62;</kbd> | Stack select down | `:tools debugger` | `dape-stack-select-down` |
| <kbd>SPC d B</kbd> | Breakpoint remove all | `:tools debugger` | `dape-breakpoint-remove-all` |
| <kbd>SPC d b</kbd> | Breakpoint toggle | `:tools debugger` | `dape-breakpoint-toggle` |
| <kbd>SPC d c</kbd> | Continue | `:tools debugger` | `dape-continue` |
| <kbd>SPC d D</kbd> | Disconnect quit | `:tools debugger` | `dape-disconnect-quit` |
| <kbd>SPC d d</kbd> |  | `:tools debugger` | `dape` |
| <kbd>SPC d e</kbd> | Breakpoint expression | `:tools debugger` | `dape-breakpoint-expression` |
| <kbd>SPC d h</kbd> | Breakpoint hits | `:tools debugger` | `dape-breakpoint-hits` |
| <kbd>SPC d i</kbd> | Info | `:tools debugger` | `dape-info` |
| <kbd>SPC d l</kbd> | Breakpoint log | `:tools debugger` | `dape-breakpoint-log` |
| <kbd>SPC d M</kbd> | Disassemble | `:tools debugger` | `dape-disassemble` |
| <kbd>SPC d m</kbd> | Memory | `:tools debugger` | `dape-memory` |
| <kbd>SPC d n</kbd> | Next | `:tools debugger` | `dape-next` |
| <kbd>SPC d o</kbd> | Step out | `:tools debugger` | `dape-step-out` |
| <kbd>SPC d p</kbd> | Pause | `:tools debugger` | `dape-pause` |
| <kbd>SPC d q</kbd> | Quit | `:tools debugger` | `dape-quit` |
| <kbd>SPC d R</kbd> | Repl | `:tools debugger` | `dape-repl` |
| <kbd>SPC d r</kbd> | Restart | `:tools debugger` | `dape-restart` |
| <kbd>SPC d S</kbd> | Select stack | `:tools debugger` | `dape-select-stack` |
| <kbd>SPC d s</kbd> | Step in | `:tools debugger` | `dape-step-in` |
| <kbd>SPC d t</kbd> | Select thread | `:tools debugger` | `dape-select-thread` |
| <kbd>SPC d w</kbd> | Watch dwim | `:tools debugger` | `dape-watch-dwim` |
| <kbd>SPC d x</kbd> | Evaluate expression | `:tools debugger` | `dape-evaluate-expression` |


<a id="menu-files-spc-f"></a>

## Menu: Files (SPC f)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC f C</kbd> | Copy this file |  | `doom/copy-this-file` |
| <kbd>SPC f c</kbd> | Open project editorconfig | `:tools editorconfig` | `editorconfig-find-current-editorconfig` |
| <kbd>SPC f D</kbd> | Delete this file |  | `doom/delete-this-file` |
| <kbd>SPC f d</kbd> | Find directory |  | `+default/dired` |
| <kbd>SPC f E</kbd> | Browse emacs.d |  | `doom/browse-in-emacsd` |
| <kbd>SPC f e</kbd> | Find file in emacs.d |  | `doom/find-file-in-emacsd` |
| <kbd>SPC f F</kbd> | Find file from here |  | `+default/find-file-under-here` |
| <kbd>SPC f f</kbd> | Find file |  | `find-file` |
| <kbd>SPC f l</kbd> | Locate file |  | `locate` |
| <kbd>SPC f P</kbd> | Browse private config |  | `doom/open-private-config` |
| <kbd>SPC f p</kbd> | Find file in private config |  | `doom/find-file-in-private-config` |
| <kbd>SPC f R</kbd> | Rename/move file |  | `doom/move-this-file` |
| <kbd>SPC f r</kbd> | Recent files |  | `recentf-open-files` |
| <kbd>SPC f S</kbd> | Save file as&hellip; |  | `write-file` |
| <kbd>SPC f s</kbd> | Save file |  | `basic-save-buffer` |
| <kbd>SPC f U</kbd> | Sudo this file |  | `doom/sudo-this-file` |
| <kbd>SPC f u</kbd> | Sudo find file |  | `doom/sudo-find-file` |
| <kbd>SPC f Y</kbd> | Yank file path from project |  | `+default/yank-buffer-path-relative-to-project` |
| <kbd>SPC f y</kbd> | Yank file path |  | `+default/yank-buffer-path` |


<a id="menu-git-spc-g"></a>

## Menu: Git (SPC g)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC g '</kbd> | Forge dispatch | `:tools magit +forge` | `forge-dispatch` |
| <kbd>SPC g .</kbd> | Magit file dispatch |  | `magit-file-dispatch` |
| <kbd>SPC g /</kbd> | Magit dispatch |  | `magit-dispatch` |
| <kbd>SPC g &#91;</kbd> | Jump to previous hunk |  | `+vc-gutter/previous-hunk` |
| <kbd>SPC g &#93;</kbd> | Jump to next hunk |  | `+vc-gutter/next-hunk` |
| <kbd>SPC g B</kbd> | Magit blame |  | `magit-blame-addition` |
| <kbd>SPC g b</kbd> | Magit switch branch |  | `magit-branch-checkout` |
| <kbd>SPC g C</kbd> | Magit clone |  | `magit-clone` |
| <kbd>SPC g D</kbd> | Magit file delete |  | `magit-file-delete` |
| <kbd>SPC g F</kbd> | Magit fetch |  | `magit-fetch` |
| <kbd>SPC g G</kbd> | Magit status here |  | `magit-status-here` |
| <kbd>SPC g g</kbd> | Magit status |  | `magit-status` |
| <kbd>SPC g L</kbd> | Magit buffer log |  | `magit-log-buffer-file` |
| <kbd>SPC g R</kbd> | Revert file |  | `vc-revert` |
| <kbd>SPC g r</kbd> | Revert hunk at point |  | `+vc-gutter/save-and-revert-hunk` |
| <kbd>SPC g S</kbd> | Git stage this file |  | `magit-file-stage` |
| <kbd>SPC g s</kbd> | Stage hunk at point |  | `+vc-gutter/stage-hunk` |
| <kbd>SPC g t</kbd> | Git time machine |  | `git-timemachine-toggle` |
| <kbd>SPC g U</kbd> | Git unstage this file |  | `magit-file-unstage` |
| <kbd>SPC g Y</kbd> | Copy link to homepage |  | `+vc/git-link-kill-homepage` |
| <kbd>SPC g y</kbd> | Copy link to remote |  | `+vc/git-link-kill` |
| <kbd>SPC g c b</kbd> | Branch |  | `magit-branch-and-checkout` |
| <kbd>SPC g c c</kbd> | Commit |  | `magit-commit-create` |
| <kbd>SPC g c f</kbd> | Fixup |  | `magit-commit-fixup` |
| <kbd>SPC g c i</kbd> | Issue | `:tools magit +forge` | `forge-create-issue` |
| <kbd>SPC g c p</kbd> | Pull request | `:tools magit +forge` | `forge-create-pullreq` |
| <kbd>SPC g c R</kbd> | Clone repo |  | `magit-clone` |
| <kbd>SPC g c r</kbd> | Initialize repo |  | `magit-init` |
| <kbd>SPC g f c</kbd> | Find commit |  | `magit-show-commit` |
| <kbd>SPC g f f</kbd> | Find file |  | `magit-find-file` |
| <kbd>SPC g f g</kbd> | Find gitconfig file |  | `magit-find-git-config-file` |
| <kbd>SPC g f i</kbd> | Find issue | `:tools magit +forge` | `forge-visit-issue` |
| <kbd>SPC g f p</kbd> | Find pull request | `:tools magit +forge` | `forge-visit-pullreq` |
| <kbd>SPC g l i</kbd> | List issues | `:tools magit +forge` | `forge-list-issues` |
| <kbd>SPC g l n</kbd> | List notifications | `:tools magit +forge` | `forge-list-notifications` |
| <kbd>SPC g l p</kbd> | List pull requests | `:tools magit +forge` | `forge-list-pullreqs` |
| <kbd>SPC g l r</kbd> | List repositories |  | `magit-list-repositories` |
| <kbd>SPC g l s</kbd> | List submodules |  | `magit-list-submodules` |
| <kbd>SPC g o c</kbd> | Browse commit | `:tools magit +forge` | `forge-browse-commit` |
| <kbd>SPC g o h</kbd> | Browse homepage |  | `+vc/git-link-homepage` |
| <kbd>SPC g o I</kbd> | Browse issues | `:tools magit +forge` | `forge-browse-issues` |
| <kbd>SPC g o i</kbd> | Browse an issue | `:tools magit +forge` | `forge-browse-issue` |
| <kbd>SPC g o o</kbd> | Browse file or region |  | `+vc/git-link` |
| <kbd>SPC g o P</kbd> | Browse pull requests | `:tools magit +forge` | `forge-browse-pullreqs` |
| <kbd>SPC g o p</kbd> | Browse a pull request | `:tools magit +forge` | `forge-browse-pullreq` |
| <kbd>SPC g o r</kbd> | Browse remote | `:tools magit +forge` | `forge-browse-remote` |


<a id="menu-insert-spc-i"></a>

## Menu: Insert (SPC i)

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC i e</kbd> | Emoji | `emoji-search` |
| <kbd>SPC i F</kbd> | Current file path |  |
| <kbd>SPC i f</kbd> | Current file name | `+default/insert-file-path` |
| <kbd>SPC i p</kbd> | Evil ex path |  |
| <kbd>SPC i r</kbd> | From evil register | `evil-show-registers` |
| <kbd>SPC i s</kbd> | Snippet | `yas-insert-snippet` |
| <kbd>SPC i u</kbd> | Unicode | `insert-char` |
| <kbd>SPC i y</kbd> | From clipboard | `+default/yank-pop` |


<a id="menu-notes-spc-n"></a>

## Menu: Notes (SPC n)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC n &#42;</kbd> | Search notes for symbol |  | `+default/search-notes-for-symbol-at-point` |
| <kbd>SPC n a</kbd> | Org agenda |  | `org-agenda` |
| <kbd>SPC n C</kbd> | Cancel current org-clock |  | `org-clock-cancel` |
| <kbd>SPC n c</kbd> | Toggle last org-clock |  | `+org/toggle-last-clock` |
| <kbd>SPC n d</kbd> | Open deft | `:ui deft` | `deft` |
| <kbd>SPC n F</kbd> | Browse notes |  | `+default/browse-notes` |
| <kbd>SPC n f</kbd> | Find file in notes |  | `+default/find-in-notes` |
| <kbd>SPC n l</kbd> | Org store link |  | `org-store-link` |
| <kbd>SPC n m</kbd> | Tags search |  | `org-tags-view` |
| <kbd>SPC n N</kbd> | Goto capture |  | `org-capture-goto-target` |
| <kbd>SPC n n</kbd> | Org capture |  | `org-capture` |
| <kbd>SPC n o</kbd> | Active org-clock |  | `org-clock-goto` |
| <kbd>SPC n S</kbd> | Search org agenda headlines |  | `+default/org-notes-headlines` |
| <kbd>SPC n s</kbd> | Search notes |  | `+default/org-notes-search` |
| <kbd>SPC n t</kbd> | Todo list |  | `org-todo-list` |
| <kbd>SPC n v</kbd> | View search |  | `org-search-view` |
| <kbd>SPC n Y</kbd> | Org export to clipboard as RTF |  | `+org/export-to-clipboard-as-rich-text` |
| <kbd>SPC n y</kbd> | Org export to clipboard |  | `+org/export-to-clipboard` |
| <kbd>SPC n r a</kbd> | Open random node | `:lang org +roam` | `org-roam-node-random` |
| <kbd>SPC n r F</kbd> | Find ref | `:lang org +roam` | `org-roam-ref-find` |
| <kbd>SPC n r f</kbd> | Find node | `:lang org +roam` | `org-roam-node-find` |
| <kbd>SPC n r g</kbd> | Show graph | `:lang org +roam` | `org-roam-graph` |
| <kbd>SPC n r i</kbd> | Insert node | `:lang org +roam` | `org-roam-node-insert` |
| <kbd>SPC n r n</kbd> | Capture to node | `:lang org +roam` | `org-roam-capture` |
| <kbd>SPC n r R</kbd> | Launch roam buffer | `:lang org +roam` | `org-roam-buffer-display-dedicated` |
| <kbd>SPC n r r</kbd> | Toggle roam buffer | `:lang org +roam` | `org-roam-buffer-toggle` |
| <kbd>SPC n r s</kbd> | Sync database | `:lang org +roam` | `org-roam-db-sync` |
| <kbd>SPC n r d -</kbd> | Find directory | `:lang org +roam` | `org-roam-dailies-find-directory` |
| <kbd>SPC n r d b</kbd> | Goto previous note | `:lang org +roam` | `org-roam-dailies-goto-previous-note` |
| <kbd>SPC n r d D</kbd> | Capture date | `:lang org +roam` | `org-roam-dailies-capture-date` |
| <kbd>SPC n r d d</kbd> | Goto date | `:lang org +roam` | `org-roam-dailies-goto-date` |
| <kbd>SPC n r d f</kbd> | Goto next note | `:lang org +roam` | `org-roam-dailies-goto-next-note` |
| <kbd>SPC n r d M</kbd> | Capture tomorrow | `:lang org +roam` | `org-roam-dailies-capture-tomorrow` |
| <kbd>SPC n r d m</kbd> | Goto tomorrow | `:lang org +roam` | `org-roam-dailies-goto-tomorrow` |
| <kbd>SPC n r d n</kbd> | Capture today | `:lang org +roam` | `org-roam-dailies-capture-today` |
| <kbd>SPC n r d T</kbd> | Capture today | `:lang org +roam` | `org-roam-dailies-capture-today` |
| <kbd>SPC n r d t</kbd> | Goto today | `:lang org +roam` | `org-roam-dailies-goto-today` |
| <kbd>SPC n r d Y</kbd> | Capture yesterday | `:lang org +roam` | `org-roam-dailies-capture-yesterday` |
| <kbd>SPC n r d y</kbd> | Goto yesterday | `:lang org +roam` | `org-roam-dailies-goto-yesterday` |


<a id="menu-open-spc-o"></a>

## Menu: Open (SPC o)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC o -</kbd> | Dired |  | `dired-jump` |
| <kbd>SPC o A</kbd> | Org agenda |  | `org-agenda` |
| <kbd>SPC o b</kbd> | Default browser |  | `browse-url-of-file` |
| <kbd>SPC o D</kbd> | Docker | `:tools docker` | `docker` |
| <kbd>SPC o d</kbd> | Start a debugger | `:tools debugger` | `+debugger/start` |
| <kbd>SPC o E</kbd> | Open eshell here | `:term eshell` | `+eshell/here` |
| <kbd>SPC o e</kbd> | Toggle eshell popup | `:term eshell` | `+eshell/toggle` |
| <kbd>SPC o F</kbd> | Select frame |  | `select-frame-by-name` |
| <kbd>SPC o f</kbd> | New frame |  | `make-frame` |
| <kbd>SPC o m</kbd> | Mail | `:email mu4e` | `=mu4e` |
| <kbd>SPC o P</kbd> | Find file in project sidebar | `:ui treemacs` | `treemacs-find-file` |
| <kbd>SPC o p</kbd> | Project sidebar | `:ui treemacs` | `+treemacs/toggle` |
| <kbd>SPC o R</kbd> | REPL (same window) |  | `+eval/open-repl-same-window` |
| <kbd>SPC o r</kbd> | REPL |  | `+eval/open-repl-other-window` |
| <kbd>SPC o T</kbd> | Open vterm here | `:term vterm` | `+vterm/here` |
| <kbd>SPC o t</kbd> | Toggle vterm popup | `:term vterm` | `+vterm/toggle` |
| <kbd>SPC o a a</kbd> | Agenda |  | `org-agenda` |
| <kbd>SPC o a m</kbd> | Tags search |  | `org-tags-view` |
| <kbd>SPC o a t</kbd> | Todo list |  | `org-todo-list` |
| <kbd>SPC o a v</kbd> | View search |  | `org-search-view` |


<a id="menu-projects-spc-p"></a>

## Menu: Projects (SPC p)

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC p !</kbd> | Run cmd in project root | `projectile-run-shell-command-in-root` |
| <kbd>SPC p &#38;</kbd> | Async cmd in project root | `projectile-run-async-shell-command-in-root` |
| <kbd>SPC p .</kbd> | Browse project | `+default/browse-project` |
| <kbd>SPC p &#62;</kbd> | Browse other project | `doom/browse-in-other-project` |
| <kbd>SPC p a</kbd> | Add new project | `projectile-add-known-project` |
| <kbd>SPC p b</kbd> | Switch to project buffer | `projectile-switch-to-buffer` |
| <kbd>SPC p C</kbd> | Repeat last command | `projectile-repeat-last-command` |
| <kbd>SPC p c</kbd> | Compile in project | `projectile-compile-project` |
| <kbd>SPC p D</kbd> | Discover projects in folder | `+default/discover-projects` |
| <kbd>SPC p d</kbd> | Remove known project | `projectile-remove-known-project` |
| <kbd>SPC p e</kbd> | Edit project .dir-locals | `projectile-edit-dir-locals` |
| <kbd>SPC p F</kbd> | Find file in other project | `doom/find-file-in-other-project` |
| <kbd>SPC p f</kbd> | Find file in project | `projectile-find-file` |
| <kbd>SPC p g</kbd> | Configure project | `projectile-configure-project` |
| <kbd>SPC p i</kbd> | Invalidate project cache | `projectile-invalidate-cache` |
| <kbd>SPC p k</kbd> | Kill project buffers | `projectile-kill-buffers` |
| <kbd>SPC p o</kbd> | Find sibling file | `find-sibling-file` |
| <kbd>SPC p p</kbd> | Switch project | `projectile-switch-project` |
| <kbd>SPC p R</kbd> | Run project | `projectile-run-project` |
| <kbd>SPC p r</kbd> | Find recent project files | `projectile-recentf` |
| <kbd>SPC p s</kbd> | Save project files | `projectile-save-project-buffers` |
| <kbd>SPC p T</kbd> | Test project | `projectile-test-project` |
| <kbd>SPC p X</kbd> | Switch to scratch buffer | `doom/switch-to-project-scratch-buffer` |
| <kbd>SPC p x</kbd> | Toggle scratch buffer | `doom/toggle-project-scratch-buffer` |


<a id="menu-quit-and-session-spc-q"></a>

## Menu: Quit and session (SPC q)

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC q d</kbd> | Restart emacs server | `+default/restart-server` |
| <kbd>SPC q F</kbd> | Clear current frame | `doom/kill-all-buffers` |
| <kbd>SPC q f</kbd> | Delete frame | `delete-frame` |
| <kbd>SPC q K</kbd> | Kill Emacs (and daemon) | `save-buffers-kill-emacs` |
| <kbd>SPC q L</kbd> | Restore session from file | `doom/load-session` |
| <kbd>SPC q l</kbd> | Restore last session | `doom/quickload-session` |
| <kbd>SPC q Q</kbd> | Quit Emacs without saving | `evil-quit-all-with-error-code` |
| <kbd>SPC q q</kbd> | Quit Emacs | `save-buffers-kill-terminal` |
| <kbd>SPC q r</kbd> | Restart Emacs | `doom/restart` |
| <kbd>SPC q S</kbd> | Save session to file | `doom/save-session` |
| <kbd>SPC q s</kbd> | Quick save current session | `doom/quicksave-session` |


<a id="menu-search-spc-s"></a>

## Menu: Search (SPC s)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC s B</kbd> | Search all open buffers |  |  |
| <kbd>SPC s b</kbd> | Search buffer |  | `+default/search-buffer` |
| <kbd>SPC s D</kbd> | Search other directory |  | `+default/search-other-cwd` |
| <kbd>SPC s d</kbd> | Search current directory |  | `+default/search-cwd` |
| <kbd>SPC s e</kbd> | Search .emacs.d |  | `+default/search-emacsd` |
| <kbd>SPC s f</kbd> | Locate file |  | `locate` |
| <kbd>SPC s I</kbd> | Jump to symbol in open buffers |  | `consult-imenu-multi` |
| <kbd>SPC s i</kbd> | Jump to symbol |  | `imenu` |
| <kbd>SPC s j</kbd> | Jump list |  | `evil-show-jumps` |
| <kbd>SPC s K</kbd> | Look up in all docsets | `:tools lookup +docsets` | `+lookup/in-all-docsets` |
| <kbd>SPC s k</kbd> | Look up in local docsets | `:tools lookup +docsets` | `+lookup/in-docsets` |
| <kbd>SPC s L</kbd> | Jump to link |  | `ffap-menu` |
| <kbd>SPC s l</kbd> | Jump to visible link |  | `link-hint-open-link` |
| <kbd>SPC s m</kbd> | Jump to bookmark |  | `bookmark-jump` |
| <kbd>SPC s O</kbd> | Look up online (w/ prompt) |  | `+lookup/online-select` |
| <kbd>SPC s o</kbd> | Look up online |  | `+lookup/online` |
| <kbd>SPC s P</kbd> | Search other project |  | `+default/search-other-project` |
| <kbd>SPC s p</kbd> | Search project |  | `+default/search-project` |
| <kbd>SPC s r</kbd> | Jump to mark |  | `evil-show-marks` |
| <kbd>SPC s S</kbd> | Search buffer for thing at point |  | `+vertico/search-symbol-at-point` |
| <kbd>SPC s s</kbd> | Search buffer |  | `+default/search-buffer` |
| <kbd>SPC s T</kbd> | Thesaurus |  | `+lookup/synonyms` |
| <kbd>SPC s t</kbd> | Dictionary |  | `+lookup/dictionary-definition` |
| <kbd>SPC s u</kbd> | Undo history |  | `vundo` |


<a id="menu-toggle-spc-t"></a>

## Menu: Toggle (SPC t)

| Keys | What it does | Needs | Command |
|---|---|---|---|
| <kbd>SPC t b</kbd> | Big mode |  | `doom-big-font-mode` |
| <kbd>SPC t c</kbd> | Fill Column Indicator |  | `global-display-fill-column-indicator-mode` |
| <kbd>SPC t d</kbd> | Diff Highlights (Git Gutter) |  | `diff-hl-mode` |
| <kbd>SPC t F</kbd> | Frame fullscreen |  | `toggle-frame-fullscreen` |
| <kbd>SPC t f</kbd> | Flycheck |  | `flycheck-mode` |
| <kbd>SPC t g</kbd> | Evil goggles |  | `evil-goggles-mode` |
| <kbd>SPC t I</kbd> | Indent style |  | `doom/toggle-indent-style` |
| <kbd>SPC t i</kbd> | Indent guides | `:ui indent-guides` | `indent-bars-mode` |
| <kbd>SPC t l</kbd> | Line numbers |  | `doom/toggle-line-numbers` |
| <kbd>SPC t m</kbd> | Minimap | `:ui minimap` | `demap-toggle` |
| <kbd>SPC t p</kbd> | Slide show | `:lang org +present` | `org-tree-slide-mode` |
| <kbd>SPC t r</kbd> | Read-only mode |  | `read-only-mode` |
| <kbd>SPC t s</kbd> | Spell checker | `:checkers spell` | `flyspell-mode` |
| <kbd>SPC t v</kbd> | Visible mode |  | `visible-mode` |
| <kbd>SPC t w</kbd> | Soft line wrapping |  | `visual-line-mode` |
| <kbd>SPC t Z</kbd> | Zen mode (fullscreen) | `:ui zen` | `+zen/toggle-fullscreen` |
| <kbd>SPC t z</kbd> | Zen mode | `:ui zen` | `+zen/toggle` |

---

[← If you come from another editor](23-if-you-come-from-another-editor.md) · [Contents](README.md) · [About this reference →](25-about-this-reference.md)
