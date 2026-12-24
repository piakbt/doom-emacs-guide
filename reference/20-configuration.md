<a id="configuration"></a>

# Configuration


<a id="where-things-are"></a>

## Where things are

| What | Where |
|---|---|
| Doom itself | `~/.config/emacs` or `~/.emacs.d`. Do not change anything there |
| Your configuration | `~/.config/doom` or `~/.doom.d`. Keep it under version control |
| The `doom` program | `~/.config/emacs/bin/doom`; add this folder to your `PATH` |

<kbd>SPC f p</kbd> opens a file of your configuration, <kbd>SPC f P</kbd> opens the folder.


<a id="the-three-files"></a>

## The three files

| File | Contains | Afterwards |
|---|---|---|
| `init.el` | the list of modules | `doom sync` and restart |
| `packages.el` | extra packages | `doom sync` and restart |
| `config.el` | everything else | restart, or <kbd>SPC h r r</kbd>; no sync needed |

<kbd>SPC h r r</kbd> runs `doom sync` in a popup and loads your configuration into the running Emacs. It is convenient, but not perfect: when something behaves oddly afterwards, restart. To try a single line, put the cursor on it and press <kbd>g r r</kbd>.


<a id="modules"></a>

## Modules

In `init.el`, a module is on when there are no semicolons before its name. Some take options, called *flags*: write them in parentheses.

```emacs-lisp
:ui
treemacs                ; on
;;zen                   ; off
(vc-gutter +pretty)     ; on, with a flag
```

Modules that are off by default and worth a look:

| Module | Gives you |
|---|---|
| `:ui treemacs` | a file tree |
| `:term vterm` | a terminal |
| `:tools lsp` | IDE features, together with `+lsp` on a language |
| `(:editor format +onsave)` | formatting on save |
| `:editor multiple-cursors` | several cursors |
| `:checkers spell` | spell checking |
| `:ui window-select` | choosing a window by letter |
| `:ui zen` | distraction-free writing |
| `:ui indent-guides` | vertical lines for indentation |
| `:tools direnv` | environment variables per project |
| `:os tty` | better behaviour in a terminal |
| `:tools tree-sitter` | more precise colours and code structure |


<a id="settings-2"></a>

## Settings

```emacs-lisp
;; config.el
(setq user-full-name "Your Name"
      user-mail-address "you@example.com")

(setq doom-theme 'doom-one)
(setq doom-font (font-spec :family "JetBrains Mono" :size 14))
(setq display-line-numbers-type 'relative)
(setq org-directory "~/org/")
```

Settings of a package go into `after!`. Doom loads packages when they are needed, and this way your value is applied after Doom's own:

```emacs-lisp
(after! magit
  (setq magit-diff-refine-hunk 'all))
```

Do not wrap variables that start with `doom-` or `+`, or paths such as `org-directory`: they are read earlier.

**Settings for one kind of file** use a hook, and **for one project** a file named `.dir-locals.el`, which <kbd>SPC p e</kbd> creates for you.

```emacs-lisp
(setq-hook! 'sh-mode-hook sh-basic-offset 2)
(add-hook! 'org-mode-hook #'visual-line-mode)
```


<a id="keys-of-your-own"></a>

## Keys of your own

`map!` defines keys. The letters say in which state: `:n` Normal, `:i` Insert, `:v` Visual, and they can be combined, as in `:nv`.

```emacs-lisp
;; A key for Normal state
(map! :n "C-s" #'save-buffer)

;; Entries in the leader menu
(map! :leader
      :desc "Find a word in notes" "s n" #'+default/org-notes-search
      (:prefix ("y" . "my things")
       :desc "Open the inbox" "i" (cmd! (find-file "~/org/inbox.org"))
       :desc "Today's agenda" "a" #'org-agenda-list))

;; Only in Dired
(map! :after dired
      :map dired-mode-map
      :n "e" #'dired-find-file)

;; Remove a key
(map! :n "C-t" nil)
```

Leave Insert state by typing two letters quickly:

```emacs-lisp
(setq evil-escape-key-sequence "jk")
```

Give <kbd>s</kbd> and <kbd>S</kbd> their Vim meaning back:

```emacs-lisp
(remove-hook 'doom-first-input-hook #'evil-snipe-mode)
```

To see whether your key works, ask with <kbd>SPC h k</kbd>. If the answer is another command, a more specific keymap wins: find its name in the help page and bind the key there with `:map`.


<a id="packages"></a>

## Packages

```emacs-lisp
;; packages.el
(package! rainbow-mode)

(package! some-package
  :recipe (:host github :repo "someone/some-package"))

(package! evil-snipe :disable t)      ; do not use this one
```

```emacs-lisp
;; config.el
(use-package! rainbow-mode
  :commands rainbow-mode)
```

Then run `doom sync` and restart. Do not use `package-install`: Doom would remove the package at the next sync. Many instructions on the web use `use-package` with `:ensure t`; in Doom, declare the package in `packages.el` and leave `:ensure` out.

---

[← Quitting and restarting](19-quitting-and-restarting.md) · [Contents](README.md) · [The doom command →](21-the-doom-command.md)
