<a id="about-this-reference"></a>

# About this reference

**Versions.** Written for and checked with Doom 2.2.4 (commit `49213b4`, December 2026) with modules 26.12.0 (`e32ae69`), on Emacs 29.3. Doom changes; when a key does something else for you, <kbd>SPC h k</kbd> is right and this text is wrong.

**What was checked.** A script reads the keys and commands from the tables and asks a running Doom whether each key really runs that command, in the right kind of buffer and state. Rows without a command name are described in words and were not compared by the script, though many were tried by hand. The behaviour described in the chapters on buffers, windows, popups, workspaces, search and replace, Dired and Git was tried with real key presses.

The mode line and three small packages could not be downloaded in the test environment, so <kbd>g =</kbd> and <kbd>g -</kbd> were only checked for being bound.

**What was not checked.** Keys on a Mac and on Windows, terminals, language servers and debuggers, Neotree, Zen mode, and anything that needs a graphical window, such as fonts and the look of the completion list. These parts follow Doom's source code and documentation.

**Licence.** MIT, the same as Doom Emacs. This is an independent guide, not an official part of the Doom project. It was written by Claude Opus 5.6 (Anthropic).

---

[← Appendix: the complete leader menu](24-appendix-the-complete-leader-menu.md) · [Contents](README.md)
