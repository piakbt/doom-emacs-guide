<a id="workspaces-and-sessions"></a>

# Workspaces and sessions


<a id="how-workspaces-behave"></a>

## How workspaces behave

A workspace remembers two things: a layout of windows and a list of buffers. The technical name you will meet in commands and documentation is *perspective* or `persp`.

-   Opening a project with <kbd>SPC p p</kbd> creates a workspace with the project's name, or goes to it if there is one. If the current workspace is still empty, Doom uses it instead of making a new one.
-   Opening a file with <kbd>SPC f f</kbd> never changes the workspace, even if the file belongs to another project.
-   A buffer can belong to several workspaces. It gets into a workspace by being shown there.
-   Deleting a workspace closes the buffers that belong to no other.
-   `main` always exists at the start. You can rename it.


<a id="keys"></a>

## Keys

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC TAB TAB</kbd> | Show the list | `+workspace/display` |
| <kbd>SPC TAB .</kbd> | Choose from the list | `+workspace/switch-to` |
| <kbd>M-1</kbd>, <kbd>SPC TAB 1</kbd> | Go to the first; likewise 2 to 9 | `+workspace/switch-to-0` |
| <kbd>M-0</kbd>, <kbd>SPC TAB 0</kbd> | Go to the last one | `+workspace/switch-to-final` |
| <kbd>SPC TAB &#96;</kbd> | Back to the previous one | `+workspace/other` |
| <kbd>g t</kbd> | Next | `+workspace:switch-next` |
| <kbd>g T</kbd> | Previous | `+workspace:switch-previous` |
| <kbd>&#93; w</kbd>, <kbd>SPC TAB &#93;</kbd> | Next | `+workspace/switch-right` |
| <kbd>&#91; w</kbd>, <kbd>SPC TAB &#91;</kbd> | Previous | `+workspace/switch-left` |
| <kbd>SPC TAB n</kbd>, <kbd>C-t</kbd> | New | `+workspace/new` |
| <kbd>SPC TAB N</kbd> | New, with a name | `+workspace/new-named` |
| <kbd>SPC TAB r</kbd> | Rename | `+workspace/rename` |
| <kbd>SPC TAB d</kbd> | Delete the current one | `+workspace/kill` |
| <kbd>SPC TAB s</kbd> | Save this workspace under its name | `+workspace/save` |
| <kbd>SPC TAB l</kbd> | Load a saved workspace into this session | `+workspace/load` |
| <kbd>SPC TAB D</kbd> | Delete a saved workspace | `+workspace/delete` |
| <kbd>SPC TAB x</kbd> | Close everything and start clean. It does not ask first | `+workspace/kill-session` |

To change the order, use `+workspace/swap-left` and `+workspace/swap-right`, which have no keys.


<a id="sessions"></a>

## Sessions

A *session* is all workspaces together. Doom saves it when you quit, so there is nothing to remember.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC q l</kbd> | Restore the last session, replacing the current one | `doom/quickload-session` |
| <kbd>SPC q s</kbd> | Save the session now | `doom/quicksave-session` |
| <kbd>SPC q S</kbd> | Save it to a file of your choice | `doom/save-session` |
| <kbd>SPC q L</kbd> | Load it from a file | `doom/load-session` |

"Reload last session" on the dashboard does the same as <kbd>SPC q l</kbd>. A session holds files, folders and layout. Terminals, help pages and Magit buffers are not restored.


<a id="settings"></a>

## Settings

```emacs-lisp
;; Never create a workspace when switching projects
(setq +workspaces-on-switch-project-behavior nil)

;; Always create one, even if the current one is empty
(setq +workspaces-on-switch-project-behavior t)

;; Do not save the session on exit
(after! persp-mode
  (setq persp-auto-save-opt 0))
```

---

[← Panels and popups](05-panels-and-popups.md) · [Contents](README.md) · [Choosing from lists →](07-choosing-from-lists.md)
