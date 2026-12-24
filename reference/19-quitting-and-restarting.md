<a id="quitting-and-restarting"></a>

# Quitting and restarting

| Keys | What it does | Command |
|---|---|---|
| <kbd>SPC q q</kbd> | Quit; offers to save and remembers the session | `save-buffers-kill-terminal` |
| <kbd>SPC q Q</kbd> | Quit without saving | `evil-quit-all-with-error-code` |
| <kbd>SPC q r</kbd> | Restart | `doom/restart` |
| <kbd>SPC q f</kbd> | Close this frame only | `delete-frame` |
| <kbd>SPC q K</kbd> | Quit, and stop the server as well | `save-buffers-kill-emacs` |

After a restart, <kbd>SPC q l</kbd> brings your session back.

**Opening files from outside.** A graphical Doom listens for `emacsclient`. `emacsclient -n file.txt` in a terminal opens the file in the running Emacs. As the editor for Git and other programs, set `export EDITOR`"emacsclient"=; finish such a file with <kbd>Z Z</kbd>.

**Running in the background.** `emacs --daemon` starts Emacs without a window, and `emacsclient -c` opens one instantly. <kbd>SPC q q</kbd> then closes only the window.

---

[← Help](18-help.md) · [Contents](README.md) · [Configuration →](20-configuration.md)
