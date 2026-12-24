<a id="help"></a>

# Help


<a id="asking-about-keys-and-commands"></a>

## Asking about keys and commands

| Keys | What it answers | Command |
|---|---|---|
| <kbd>SPC h k</kbd> | What does this key do? | `describe-key` |
| <kbd>SPC h w</kbd> | Which key runs this command? | `where-is` |
| <kbd>SPC h b b</kbd> | Which keys are there in this buffer? | `describe-bindings` |
| <kbd>SPC h f</kbd> | What does this function or command do? | `describe-function` |
| <kbd>SPC h x</kbd> | The same, commands only | `describe-command` |
| <kbd>SPC h v</kbd> | What is this variable, and what is its value? | `describe-variable` |
| <kbd>SPC h o</kbd> | Any of the two | `describe-symbol` |
| <kbd>SPC h m</kbd> | Which modes are on here, and what are their keys? | `describe-mode` |
| <kbd>SPC h F</kbd> | What is this colour or font style? | `describe-face` |
| <kbd>SPC h '</kbd> | What is this character? | `doom/describe-char` |
| <kbd>SPC h l</kbd> | What did I just press? | `view-lossage` |
| <kbd>SPC h e</kbd> | What were the last messages? | `view-echo-area-messages` |
| <kbd>SPC h a</kbd> | What is there about this word? | `apropos` |

In a help page, <kbd>TAB</kbd> goes to the next link, <kbd>RET</kbd> follows it and <kbd>q</kbd> closes the page. The help keys also work after <kbd>C-h</kbd> instead of <kbd>SPC h</kbd>.


<a id="asking-about-doom"></a>

## Asking about Doom

| Keys | What it shows | Command |
|---|---|---|
| <kbd>SPC h h</kbd> | Doom's documentation | `doom/help` |
| <kbd>SPC h d s</kbd> | Search its headings | `doom/docs-headings` |
| <kbd>SPC h d m</kbd> | Documentation of a module | `doom/describe-module` |
| <kbd>SPC h p</kbd> | A package: which module installs it, where it is configured | `doom/describe-package` |
| <kbd>SPC h u</kbd> | Doom's configuration functions, such as `set-popup-rule!` | `doom/describe-autodef` |
| <kbd>SPC h V</kbd> | Settings that Doom itself offers | `doom/describe-option` |
| <kbd>SPC h n</kbd> | What is new | `doom/help-news` |
| <kbd>SPC h d v</kbd> | Versions | `doom/version` |

In your configuration files, <kbd>K</kbd> on any name opens its documentation, and <kbd>g d</kbd> its source. On a module in `init.el`, <kbd>K</kbd> opens the documentation of that module.


<a id="manuals"></a>

## Manuals

| Keys | What it opens | Command |
|---|---|---|
| <kbd>SPC h i</kbd> | All installed manuals | `info` |
| <kbd>SPC h R</kbd> | One manual by name | `info-display-manual` |
| <kbd>SPC h W</kbd> | A system manual page | `+default/man-or-woman` |

---

[← Appearance and toggles](17-appearance-and-toggles.md) · [Contents](README.md) · [Quitting and restarting →](19-quitting-and-restarting.md)
