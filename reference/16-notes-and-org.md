<a id="notes-and-org"></a>

# Notes and Org

Org is a whole world of its own: notes, tasks, calendars, tables, documents. Here are only the doors into it.

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC X</kbd>, <kbd>SPC n n</kbd> | Write down a note or a task, from anywhere | `org-capture` |
| <kbd>SPC n a</kbd> | Agenda | `org-agenda` |
| <kbd>SPC n t</kbd> | All tasks | `org-todo-list` |
| <kbd>SPC n f</kbd> | Open a file from your notes folder | `+default/find-in-notes` |
| <kbd>SPC n s</kbd> | Search your notes | `+default/org-notes-search` |
| <kbd>SPC n l</kbd> | Remember a link to this place | `org-store-link` |

Notes live in `~/org/`; change `org-directory` in `config.el` if you want them elsewhere. Inside an Org file, <kbd>SPC m</kbd> holds everything specific to Org.

---

[← Terminals and commands](15-terminals-and-commands.md) · [Contents](README.md) · [Appearance and toggles →](17-appearance-and-toggles.md)
