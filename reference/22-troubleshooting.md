<a id="troubleshooting"></a>

# Troubleshooting


<a id="first-steps"></a>

## First steps

1.  Restart Emacs. A surprising number of oddities end there.
2.  Run `doom sync`, then restart.
3.  Run `doom doctor` and read what it says.
4.  Undo your last change to the configuration. If you keep it in Git, `git diff` shows it.
5.  Look at <kbd>SPC h e</kbd>: the message that flashed by is still there.


<a id="is-it-doom-or-my-configuration"></a>

## Is it Doom or my configuration?

<kbd>SPC h E</kbd> opens a sandbox: a separate Emacs where you can run a piece of code with Doom but without your configuration, or without either. If the problem disappears there, it comes from your files.

<kbd>SPC h d d</kbd> switches debug mode on. The next error then opens a *backtrace* that shows where it came from, which is also what people will ask for when you report a bug.


<a id="common-situations"></a>

## Common situations

| What you see | What is going on |
|---|---|
| Letters do strange things | You are in Normal state. <kbd>i</kbd> to type, <kbd>u</kbd> to undo |
| Nothing reacts to <kbd>SPC</kbd> | You are in Insert state (<kbd>ESC</kbd>) or in Emacs state (<kbd>C-z</kbd>) |
| A question at the bottom waits for an answer | <kbd>ESC</kbd> or <kbd>C-g</kbd>. If the cursor is elsewhere, click on the question first |
| Half of the file is gone | It is narrowed: <kbd>SPC b -</kbd>. Or folded: <kbd>z r</kbd> |
| My windows are a mess | <kbd>C-w u</kbd> until it looks right |
| The buffer I look for is not in <kbd>SPC ,</kbd> | It is in another workspace: <kbd>SPC &#60;</kbd> |
| A new file does not appear in <kbd>SPC SPC</kbd> | <kbd>SPC p i</kbd>, or it is ignored by Git |
| <kbd>C-&#96;</kbd> or <kbd>C-;</kbd> does nothing | Terminals cannot send them. Use <kbd>SPC &#126;</kbd> and <kbd>SPC a</kbd>, or the graphical Emacs |
| A change in `config.el` has no effect | Wrap it in `after!`, or check that you do not have both `~/.doom.d` and `~/.config/doom` |
| A key of mine does not work | <kbd>SPC h k</kbd> shows which one wins |
| Icons are boxes | Install the font: <kbd>SPC :</kbd>, `nerd-icons-install-fonts`, then restart |
| "Command not found" for an installed program | `doom env`, then restart |


<a id="where-to-ask"></a>

## Where to ask

The [Doom forum](https://discourse.doomemacs.org). Search it first; most problems have been solved there already. Include what you did, what you expected, what happened, and the output of `doom info`.

---

[← The doom command](21-the-doom-command.md) · [Contents](README.md) · [If you come from another editor →](23-if-you-come-from-another-editor.md)
