# Doom Emacs guide

Two documents that go together:

- **[Tutorial](tutorial.md)**: fourteen short lessons, from the first start to
  daily work. Each explains one idea, gives you something to type and says what
  you should see. Ends with a one-page cheat sheet.
- **[Reference](reference/README.md)**: buffers, windows, panels, workspaces,
  search, projects, editing, code, files, Git, configuration, troubleshooting,
  and the complete `SPC` menu.

The same as a website, with the whole reference on one page:
**[piakbt.github.io/doom-emacs-guide](https://piakbt.github.io/doom-emacs-guide/)**.
To read it offline, open `docs/index.html` in a browser.

The guide describes Doom's default configuration with Vim keys. Things that need
a module which is off by default are marked.

## Tested against a real Doom Emacs

`test/check-bindings.el` reads the keys and commands from the text and asks a
running Doom whether each key runs that command in the right buffer and state.
`test/report.txt` is the last run with the default modules, and
`test/report-optional-modules.txt` the one with Treemacs, language server,
formatting and other modules switched on. Lines with `????` are keys that
only exist somewhere else, such as inside a prompt, and were checked by hand or not
at all; the chapter "About this reference" says what was not checked.

Nearly all steps of the lessons were played through in a terminal with real key presses.

Versions: Emacs 29.3, Doom 2.2.4 (`49213b4`), modules 26.12.0 (`e32ae69`). A few
packages that could not be downloaded (among them the mode line) were switched off
for the test.

To check the guide against your own setup:

    test/run.sh

## Related guides

- [doom-org-guide](https://github.com/piakbt/doom-org-guide): Org mode in brief
- [doom-org-manual](https://github.com/piakbt/doom-org-manual): the full Org manual
- [doom-org-roam-manual](https://github.com/piakbt/doom-org-roam-manual): Org-roam, linked notes

## How this was made

This guide was written by Claude Opus 5.6, an AI model by Anthropic, at the
request of [piakbt](https://github.com/piakbt), on 24 December 2026.

- **Writing.** The text is original. It is based on the source code and
  documentation of Doom, and on how a running Doom behaved. The appendix with the
  `SPC` menu was read out of a running Doom by a script.
- **Checking keys.** A script compared every key that is listed with a command
  name with a running Doom: 662 with the default modules, 717 with optional modules
  switched on, no mismatches in the last run. A deliberately wrong entry was
  caught, so the script does find mistakes.
- **Checking behaviour.** Claude played nearly all steps of the lessons, and much of what
  the reference says about windows, popups, workspaces, search, Dired and Git, by
  sending real key presses to Doom in a terminal. This corrected several things
  that the documentation said or Claude had first assumed.
- **Not checked.** See "About this reference": Mac and Windows keys, terminals inside
  Emacs, language servers, and what only a graphical window shows.

It has not been proofread from start to end by a person. If you find a mistake,
please open an issue.

## Building

The sources are the two `.org` files. This regenerates the web pages and the
Markdown versions (needs Org 9.7 or later, which Doom installs):

    emacs --batch -l build.el

## License

MIT, the same as Doom Emacs. See `LICENSE`.

This is an independent guide. It is not published or endorsed by the authors of
Doom Emacs.
