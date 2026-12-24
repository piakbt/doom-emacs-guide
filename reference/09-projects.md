<a id="projects"></a>

# Projects


<a id="what-counts-as-a-project"></a>

## What counts as a project

A folder with a `.git` directory, or another sign of a root such as a `.projectile` file. Doom adds a project to its list when you open a file in it. If you want a folder that is not under version control to be a project, create an empty `.projectile` file in it.


<a id="keys-2"></a>

## Keys

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC p p</kbd> | Open another project in its workspace | `projectile-switch-project` |
| <kbd>SPC SPC</kbd>, <kbd>SPC p f</kbd> | Find a file | `projectile-find-file` |
| <kbd>SPC p r</kbd> | Recent files of this project | `projectile-recentf` |
| <kbd>SPC p b</kbd> | Buffers of this project | `projectile-switch-to-buffer` |
| <kbd>SPC p .</kbd> | Browse the project folder | `+default/browse-project` |
| <kbd>SPC p !</kbd> | Run a shell command in its root | `projectile-run-shell-command-in-root` |
| <kbd>SPC p c</kbd> | Build it | `projectile-compile-project` |
| <kbd>SPC p T</kbd> | Run its tests | `projectile-test-project` |
| <kbd>SPC p R</kbd> | Run it | `projectile-run-project` |
| <kbd>SPC p C</kbd> | Repeat the last of these commands | `projectile-repeat-last-command` |
| <kbd>SPC p k</kbd> | Close its buffers | `projectile-kill-buffers` |
| <kbd>SPC p a</kbd> | Add a project to the list | `projectile-add-known-project` |
| <kbd>SPC p D</kbd> | Add all projects found in a folder | `+default/discover-projects` |
| <kbd>SPC p d</kbd> | Take one off the list | `projectile-remove-known-project` |
| <kbd>SPC p i</kbd> | Read the list of files again | `projectile-invalidate-cache` |
| <kbd>SPC p e</kbd> | Edit settings that apply to this project only | `projectile-edit-dir-locals` |

The project you are in is left out of the <kbd>SPC p p</kbd> list. If a new file does not show up in <kbd>SPC SPC</kbd>, press <kbd>SPC p i</kbd>. For your main folder with code, this in `config.el` saves you from adding projects one by one:

```emacs-lisp
(setq projectile-project-search-path '("~/code/" ("~/work/" . 2)))
```

---

[← Searching and jumping](08-searching-and-jumping.md) · [Contents](README.md) · [Editing text →](10-editing-text.md)
