# Learn Doom Emacs

A step-by-step tutorial for everyday work. The [reference](reference/README.md) goes with it.

# Table of Contents

-   [Before you start](#before-you-start)
-   [Lesson 1. The space bar is the menu](#lesson-1-the-space-bar-is-the-menu)
-   [Lesson 2. Editing with modes](#lesson-2-editing-with-modes)
-   [Lesson 3. Files and buffers](#lesson-3-files-and-buffers)
-   [Lesson 4. Choosing from a list](#lesson-4-choosing-from-a-list)
-   [Lesson 5. Projects](#lesson-5-projects)
-   [Lesson 6. Windows](#lesson-6-windows)
-   [Lesson 7. Panels that come and go](#lesson-7-panels-that-come-and-go)
-   [Lesson 8. Workspaces](#lesson-8-workspaces)
-   [Lesson 9. Search, and change everywhere](#lesson-9-search-and-change-everywhere)
-   [Lesson 10. Faster editing](#lesson-10-faster-editing)
-   [Lesson 11. Managing files](#lesson-11-managing-files)
-   [Lesson 12. Git without a terminal](#lesson-12-git-without-a-terminal)
-   [Lesson 13. Ask Doom](#lesson-13-ask-doom)
-   [Lesson 14. Make it yours](#lesson-14-make-it-yours)
-   [A working day](#a-working-day)
-   [The one-page cheat sheet](#the-one-page-cheat-sheet)
-   [What next](#what-next)

This tutorial takes you from opening Doom Emacs for the first time to using it comfortably for daily work. There are fourteen short lessons. Each one explains a single idea, gives you something to type, and tells you what you should see, so you always know whether it worked.

Read it with Doom open next to it, and type everything. One or two lessons a day is a good pace: the keys stick through use, not through reading. When you want every option of something, go to the companion [reference](reference/README.md); each lesson links to the chapter it belongs to.



<a id="before-you-start"></a>

# Before you start

You need Doom Emacs installed and started at least once. If it is not, follow [the official installation guide](https://github.com/doomemacs/core/blob/master/docs/getting_started.org). This tutorial assumes the default setup: Vim-style keys, and the modules that `doom install` switches on. You do not need to know Vim; lesson 2 teaches the minimum.

**How keys are written.** A space separates keys pressed one after another; a dash joins keys held together.

| Written | Press |
|---|---|
| <kbd>SPC f f</kbd> | Space, then `f`, then `f` |
| <kbd>C-w v</kbd> | Hold Control and press `w`, release, then `v` |
| <kbd>M-x</kbd> | Hold Alt (Option on a Mac) and press `x` |
| <kbd>S</kbd> | Shift and `s`: capital letters mean Shift |
| <kbd>RET</kbd>, <kbd>ESC</kbd>, <kbd>TAB</kbd> | Enter, Escape, Tab |
| <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup> | the small `i` means: press this while typing, in Insert mode |

**Make two practice projects.** Paste this into a terminal. The lessons rely on these exact files, and you can delete the whole folder afterwards.

```sh
mkdir -p ~/doom-practice/kitchen/src ~/doom-practice/garden
cd ~/doom-practice/kitchen
printf '# Kitchen\n\nA tiny project for practising Doom.\nThe soup needs one onion.\n' > README.md
printf 'onion\ncarrot\npotato\nsalt\n' > shopping.txt
printf '#!/bin/sh\n# Cook the soup.\nchop() {\n    echo "chopping $1"\n}\n\nchop onion\nchop carrot\necho "soup is ready"\n' > src/soup.sh
git init -q && git add . && git commit -qm "Start"
cd ~/doom-practice/garden
printf '# Garden\n\nTomatoes, basil and a cat.\n' > README.md
printf 'tomato\nbasil\n' > plants.txt
git init -q && git add . && git commit -qm "Start"
```

**If you get lost at any point**, press <kbd>ESC</kbd> a couple of times. If something is still half-finished at the bottom of the screen, press <kbd>C-g</kbd>. These two never destroy your work.



<a id="lesson-1-the-space-bar-is-the-menu"></a>

# Lesson 1. The space bar is the menu

**The idea.** Doom Emacs is three things stacked together:

-   **Emacs** is the program underneath. Everything you do in it is a *command* with a name, such as `find-file`.
-   **Evil** is a Vim emulator. It gives you editing by single letters.
-   **Doom** adds a selection of packages and one consistent menu of keys that starts with the space bar, called the *leader key*.

You do not memorise the menu. You press <kbd>SPC</kbd> and read it.

**Try it.**

1.  Start Doom. You see the dashboard: a banner and a short list of actions.
2.  Press <kbd>SPC</kbd> and wait a second. A panel opens at the bottom, listing what each next key does. Entries with a `+` are submenus.
3.  Press <kbd>f</kbd>. The panel now shows the **file** submenu. The groups are named after their first letter: `f` file, `b` buffer, `w` window, `p` project, `s` search, `g` git, `h` help, `t` toggle, `o` open, `q` quit.
4.  Press <kbd>ESC</kbd> to leave without doing anything.
5.  Press <kbd>SPC h k</kbd>, then <kbd>SPC f f</kbd>. Instead of running the command, Doom opens a panel that tells you which command those keys run. Press <kbd>q</kbd> to close it.
6.  Press <kbd>SPC :</kbd>. This is the list of *all* commands. Type `toggle line` and look at the results: next to many commands you see their keys. Press <kbd>ESC</kbd>.

**What to take away.** Whenever you wonder "how do I…?", there are two answers that always work: open the menu with <kbd>SPC</kbd> and read, or press <kbd>SPC :</kbd> and type a word that describes what you want.

**How to remember keys.** Read them as words: <kbd>SPC f f</kbd> is *file, find*, <kbd>SPC b s</kbd> is *buffer, save*, <kbd>SPC h k</kbd> is *help, key*. Most of the menu works like this, so a new key is often one you can guess. The reference has [the patterns and the exceptions](reference/01-finding-your-way.md#keys-as-words).

**On your own.** Find, using only the menu, the key that opens recent files. Then find it again through <kbd>SPC :</kbd>.

More: [Finding your way](reference/01-finding-your-way.md#finding-your-way).



<a id="lesson-2-editing-with-modes"></a>

# Lesson 2. Editing with modes

**The idea.** The same letter key does different things depending on the *mode* (Evil calls it a *state*). In **Normal** mode letters are commands: move, delete, copy. In **Insert** mode they type text. You rest in Normal mode and enter Insert mode only for typing. The mode is shown by the cursor: a block in Normal, a thin bar in Insert.

This feels slow for a few days. It pays off because most of editing is moving around and changing existing text, and in Normal mode all of that sits under your fingers without Ctrl or the mouse.

**Try it.**

1.  Press <kbd>SPC f f</kbd>. The prompt at the bottom already contains a folder. Do not delete it, just type `~/doom-practice/kitchen/shopping.txt` after it and press <kbd>RET</kbd>: a `~/` in the middle starts the path again from your home folder.
2.  Move with <kbd>j</kbd> (down), <kbd>k</kbd> (up), <kbd>h</kbd> (left) and <kbd>l</kbd> (right). <kbd>g g</kbd> jumps to the start of the file and <kbd>G</kbd> to the end.
3.  Put the cursor on the line `salt` and press <kbd>o</kbd>. A new line opens below and you are in Insert mode. Type `pepper` and press <kbd>ESC</kbd>. You are back in Normal mode.
4.  Press <kbd>d d</kbd>. The line is cut. Press <kbd>g g</kbd>, then <kbd>p</kbd>. It is pasted below the first line.
5.  Press <kbd>u</kbd>: the pasted line disappears. Press <kbd>u</kbd> again: it is back at the end of the list. <kbd>C-r</kbd> twice redoes both steps.
6.  Move to the word `carrot` and press <kbd>c i w</kbd>: "change inner word". The word disappears and you are typing. Type `cabbage`, then <kbd>ESC</kbd>.
7.  Press <kbd>u</kbd> to take that back.
8.  Save with <kbd>SPC f s</kbd>.

**What you should see.** The second line of the list is `pepper`, and a message at the bottom confirms that the file was written.

The commands worth learning first:

| Keys | What they do |
|---|---|
| <kbd>i</kbd>, <kbd>a</kbd> | type before / after the cursor |
| <kbd>o</kbd>, <kbd>O</kbd> | type on a new line below / above |
| <kbd>w</kbd>, <kbd>b</kbd>, <kbd>e</kbd> | next word, previous word, end of word |
| <kbd>0</kbd>, <kbd>$</kbd> | start / end of the line |
| <kbd>x</kbd> | delete one character |
| <kbd>d d</kbd>, <kbd>y y</kbd>, <kbd>p</kbd> | cut a line, copy a line, paste |
| <kbd>d w</kbd>, <kbd>c w</kbd> | delete a word, replace a word |
| <kbd>v</kbd>, <kbd>V</kbd> | select characters / whole lines |
| <kbd>.</kbd> | repeat the last change |

Notice the grammar: an action (<kbd>d</kbd> delete, <kbd>c</kbd> change, <kbd>y</kbd> copy) followed by a target (<kbd>w</kbd> a word, <kbd>$</kbd> to the end of the line, <kbd>i w</kbd> the word under the cursor). Every action works with every target, so ten keys give you a hundred commands.

**On your own.** Copy the line `salt` and paste it to the top of the list. Then undo until the file is as it was, and save. If you want more practice, run `vimtutor` in a terminal: it takes half an hour, and what it teaches works here. One difference: in Doom, <kbd>s</kbd> jumps to a pair of characters instead of replacing one (lesson 10).

More: [Editing text](reference/10-editing-text.md#editing-text).



<a id="lesson-3-files-and-buffers"></a>

# Lesson 3. Files and buffers

**The idea.** When you open a file, Emacs reads it into a *buffer*. You always edit the buffer; the file on disk changes only when you save. Buffers stay open in the background until you close them, and closing a window does not close a buffer. That is why there is no row of tabs to look after: you have a pile of open buffers and jump to the one you want by name.

Not every buffer is a file. The dashboard, a help page and a Git status screen are buffers too, and the same keys work in all of them.

**Try it.**

1.  Open the first file: <kbd>SPC f f</kbd>, then `~/doom-practice/kitchen/shopping.txt`.
2.  Open a second one from the same folder: <kbd>SPC .</kbd>, which starts where you already are. Type `read` and press <kbd>RET</kbd>. You are in `README.md`.
3.  Press <kbd>SPC &#96;</kbd> (space, then backtick). You are back in `shopping.txt`. Press it again. This flips between the last two buffers, and it is the quickest move in Doom.
4.  Press <kbd>SPC ,</kbd> (space, comma). This is the list of open buffers. Type `sho` and press <kbd>RET</kbd>.
5.  Close the current buffer with <kbd>SPC b k</kbd>. The window stays and shows another buffer.
6.  Get it back with <kbd>SPC f r</kbd>, the list of recent files.

**What you should see.** After step 5 the file is gone from <kbd>SPC ,</kbd>, but still exists on disk and in <kbd>SPC f r</kbd>.

**If you forget to save**, Doom asks before closing a modified file buffer, and asks again when you quit Emacs.

**On your own.** Open all three files of the kitchen project, then visit each of them again using only <kbd>SPC ,</kbd> and <kbd>SPC &#96;</kbd>.

More: [Files](reference/02-files.md#files), [Buffers](reference/03-buffers.md#buffers).



<a id="lesson-4-choosing-from-a-list"></a>

# Lesson 4. Choosing from a list

**The idea.** Files, buffers, commands, search results, projects: Doom always asks for them in the same way, with a list at the bottom of the screen that shrinks while you type. This place is called the *minibuffer*. Learn it once and you know half of Doom.

You never have to type a name exactly. Words separated by spaces may come in any order and match anywhere.

**Try it.**

1.  Press <kbd>SPC :</kbd> and type `line num`. Now change it to `num line`. The same commands match.
2.  Move through the list with <kbd>C-j</kbd> and <kbd>C-k</kbd> (or the arrow keys). Press <kbd>ESC</kbd> to leave.
3.  Press <kbd>SPC f f</kbd>. In file prompts, <kbd>C-l</kbd> goes into the highlighted folder and <kbd>C-h</kbd> goes up one level. <kbd>C-w</kbd> deletes the word before the cursor. Walk to `~/doom-practice/kitchen/src/` this way and open `soup.sh` with <kbd>RET</kbd>.
4.  Make a new file: <kbd>SPC .</kbd>, type `menu.txt`, <kbd>RET</kbd>. A name that does not exist yet simply becomes a new, empty buffer. Close it with <kbd>SPC b k</kbd> without saving, and nothing is left behind.

**A trap.** <kbd>RET</kbd> takes the highlighted candidate, not your text. If you want to create `soup` while `soup.sh` is highlighted, press <kbd>M-RET</kbd>, which accepts exactly what you typed.

**On your own.** Use <kbd>SPC :</kbd> to find and run the command that shows the Doom version. You do not need to know its name.

More: [Choosing from lists](reference/07-choosing-from-lists.md#choosing-from-lists).



<a id="lesson-5-projects"></a>

# Lesson 5. Projects

**The idea.** A *project* is a folder under version control. Doom notices it by itself as soon as you open any file inside. From then on you can go to any file by a fragment of its name, without thinking about folders. In daily work this replaces the file tree.

**Try it.**

1.  Open `~/doom-practice/garden/README.md` with <kbd>SPC f f</kbd>. That is enough for Doom to learn about the garden project. Kitchen is known already.
2.  Press <kbd>SPC p p</kbd>, type `kitchen`, <kbd>RET</kbd>. Doom asks which file to open. Type `soup`, <kbd>RET</kbd>.
3.  Press <kbd>SPC SPC</kbd> and type `shop`, <kbd>RET</kbd>. This finds a file anywhere in the current project.
4.  Press <kbd>SPC p p</kbd> again and choose `garden`, then `plants`. Kitchen is not in the list this time: a project you are already in is left out.
5.  Press <kbd>SPC ,</kbd>. You see only garden's buffers. Kitchen's have not been closed: they are in another *workspace*, which is the subject of lesson 8.

**What you should see.** When you switched projects, a short list of workspaces appeared at the bottom of the screen for a moment, with a new one named after the project.

**On your own.** Go back to kitchen with <kbd>SPC p p</kbd> and open its README with <kbd>SPC SPC</kbd>. Then open one of your own projects the same way.

More: [Projects](reference/09-projects.md#projects).



<a id="lesson-6-windows"></a>

# Lesson 6. Windows

**The idea.** In Emacs a *window* is a pane inside the application, a view onto a buffer. (What your system calls a window, Emacs calls a *frame*.) Two windows can show two files, or two places in the same file. Closing a window only removes the view.

All window keys start with <kbd>C-w</kbd>. The same menu is on <kbd>SPC w</kbd>, which is handy while learning because it shows the list.

**Try it.** Start in the kitchen project with `soup.sh` open.

1.  Press <kbd>C-w v</kbd>. The screen splits left and right, and both halves show `soup.sh`.
2.  Press <kbd>C-w l</kbd> to go to the right window. The directions are the same letters as cursor movement: <kbd>h</kbd> left, <kbd>j</kbd> down, <kbd>k</kbd> up, <kbd>l</kbd> right.
3.  Open `shopping.txt` here with <kbd>SPC SPC</kbd>. Now you see two files.
4.  Press <kbd>C-w s</kbd> to split the current window into upper and lower.
5.  Press <kbd>C-w m m</kbd>. The current window fills the screen.
6.  Press <kbd>C-w u</kbd>. The layout comes back. This is undo for windows; it works after any change you regret.
7.  Press <kbd>C-w =</kbd> to even out the sizes, and <kbd>C-w c</kbd> to close the current window.

**What you should see.** After step 7, two windows remain and no file has been closed.

**A trap.** When the last window of a workspace is closed with <kbd>C-w c</kbd>, Doom closes the workspace as well. If you want to get rid of a file and not of a window, use <kbd>SPC b k</kbd>.

**On your own.** Arrange `README.md` on the left, and `soup.sh` above `shopping.txt` on the right. Then swap sides: <kbd>C-w L</kbd> (capital) moves the current window to the right.

More: [Windows](reference/04-windows.md#windows).



<a id="lesson-7-panels-that-come-and-go"></a>

# Lesson 7. Panels that come and go

**The idea.** Help, command output, a scratch pad: these are temporary. Doom keeps them out of your layout by opening them as *popups*, panels attached to the bottom or the side of the screen. They appear, you read them, you close them, and your windows are exactly as before.

**Try it.**

1.  Press <kbd>SPC x</kbd>. A scratch buffer opens at the bottom: a place for notes that belong to no file. Press <kbd>i</kbd>, type a line, press <kbd>ESC</kbd>.
2.  Press <kbd>SPC x</kbd> again. The panel hides; the text is kept. Press it once more to see your line again, then hide it.
3.  Press <kbd>SPC h f</kbd>, type `save-buffer`, <kbd>RET</kbd>. A help panel opens and the cursor is inside it. You can scroll and search it like any buffer.
4.  Press <kbd>q</kbd>. It closes. <kbd>ESC</kbd> works too, and with <kbd>ESC</kbd> you do not even have to be in the panel.
5.  Press <kbd>SPC &#126;</kbd> (space, tilde). The last panel returns. The same key hides it. In a graphical window there is a shorter one: <kbd>C-&#96;</kbd>.

**When a panel deserves more room**, turn it into a real window: with the cursor in it, press <kbd>C-&#126;</kbd>. In a terminal, where that key does not arrive, use <kbd>SPC :</kbd> and `popup raise`.

**What to take away.** <kbd>q</kbd> closes a help-like panel, <kbd>ESC</kbd> closes most of them, <kbd>SPC &#126;</kbd> brings the last one back. Panels you type in, like scratch, do not react to <kbd>ESC</kbd>, because there it only means "back to Normal mode".

**On your own.** Open help for `kill-buffer`, go to the main window with <kbd>C-w k</kbd>, come back down to the panel with <kbd>C-w j</kbd>, and close it.

More: [Panels and popups](reference/05-panels-and-popups.md#panels-and-popups).



<a id="lesson-8-workspaces"></a>

# Lesson 8. Workspaces

**The idea.** A *workspace* is a separate desk. It has its own window layout and its own list of buffers. One project per workspace is the usual way to work, and Doom sets that up for you: you have been using workspaces since lesson 5.

The levels, from the outside in: a frame holds workspaces, a workspace holds windows, a window shows a buffer, and a buffer may belong to a file.

**Try it.**

1.  Go to kitchen with <kbd>SPC p p</kbd> (skip this if you are there) and split the screen with <kbd>C-w v</kbd>. Then open garden with <kbd>SPC p p</kbd>.
2.  Press <kbd>SPC TAB TAB</kbd>. The bottom line lists your workspaces with their numbers; the current one is highlighted.
3.  Hold Alt and press the number of kitchen, for example <kbd>M-2</kbd>, then the number of garden, for example <kbd>M-3</kbd>. Kitchen still has its split; garden has its own layout.
4.  Press <kbd>SPC TAB &#96;</kbd>. It flips between the last two workspaces, just as <kbd>SPC &#96;</kbd> does for buffers. <kbd>g t</kbd> and <kbd>g T</kbd> go to the next and previous one.
5.  In garden, press <kbd>SPC ,</kbd>: only garden's buffers. Now press <kbd>SPC &#60;</kbd>: the buffers of *all* workspaces. Leave with <kbd>ESC</kbd>.
6.  Make an empty workspace with <kbd>SPC TAB n</kbd>, and name it with <kbd>SPC TAB r</kbd>: type `notes`, <kbd>RET</kbd>.
7.  Delete it with <kbd>SPC TAB d</kbd>.

**What you should see.** You are back in one of the project workspaces, and its windows are untouched.

**Coming back tomorrow.** Doom saves your workspaces when you quit. Next time, choose "Reload last session" on the dashboard or press <kbd>SPC q l</kbd>.

**A trap.** Deleting a workspace closes the buffers that live only there. Files on disk are safe.

**On your own.** Put three of your real projects into three workspaces and move between them with Alt and a number for a day.

More: [Workspaces and sessions](reference/06-workspaces-and-sessions.md#workspaces-and-sessions).



<a id="lesson-9-search-and-change-everywhere"></a>

# Lesson 9. Search, and change everywhere

**The idea.** There are three distances to search: this file, this project, and "where was I a moment ago". The second one replaces a good part of navigation. And whatever you find across the project, you can edit in place, in one buffer.

**Try it.** Start in kitchen, in `soup.sh`.

1.  **This file.** Press <kbd>SPC s s</kbd> and type `chop`. You get a list of matching lines, and the file follows as you move with <kbd>C-j</kbd>. <kbd>RET</kbd> goes there.
2.  **This file, the Vim way.** Press <kbd>/</kbd>, type `chop`, <kbd>RET</kbd>. <kbd>n</kbd> goes to the next match, <kbd>N</kbd> to the previous one. <kbd>ESC</kbd> clears the highlighting.
3.  **This project.** Press <kbd>SPC s p</kbd> and type `onion`. Three lines in three files. Press <kbd>RET</kbd> on one of them.
4.  **Back.** Press <kbd>C-o</kbd>. It returns you to where you were before the jump.

Now replace the word in the whole project:

5.  Press <kbd>SPC s p</kbd> and type `onion` again.
6.  Press <kbd>C-c C-e</kbd>. The results move into a panel that you can edit like ordinary text.
7.  Type <kbd>:</kbd>, then `%s/onion/leek/g`, then <kbd>RET</kbd>. All three lines change in the panel. Nothing has been written yet.
8.  Press <kbd>Z Z</kbd> to apply the changes, or <kbd>Z Q</kbd> to throw them away. Apply them.

**What you should see.** The panel closes and a message says that three places were changed. The files are already saved. Open `shopping.txt`: the first line is `leek`. We will take this back with Git in lesson 12, so leave it.

**On your own.** Put the cursor on `chop` in `soup.sh` and press <kbd>SPC &#42;</kbd>. What does it save you from typing? Then press <kbd>SPC '</kbd>, which reopens your last search.

More: [Searching and jumping](reference/08-searching-and-jumping.md#searching-and-jumping).



<a id="lesson-10-faster-editing"></a>

# Lesson 10. Faster editing

**The idea.** Lesson 2 gave you the grammar: action + target. Doom adds more targets and a few actions. Here are the ones that pay off daily.

**Try it.** Open `soup.sh` in kitchen.

1.  **Comment.** Go to the line `chop carrot` and press <kbd>g c c</kbd>. The line is commented out. Press it again to undo that. <kbd>g c</kbd> is an action like <kbd>d</kbd>, so <kbd>g c i p</kbd> comments a whole paragraph.
2.  **Inside quotes.** Put the cursor inside `"soup is ready"` and press <kbd>c i "</kbd>. The text between the quotes is gone and you can type a new one. <kbd>ESC</kbd>, then <kbd>u</kbd>. The same works with <kbd>i (</kbd>, <kbd>i &#91;</kbd> and <kbd>i {</kbd>.
3.  **Surround.** On the word `carrot`, press <kbd>y s i w "</kbd>: "add a surround to the inner word: quotes". <kbd>c s " '</kbd> changes the double quotes into single ones, and <kbd>d s '</kbd> removes them.
4.  **Jump by sight.** At the start of the line `# Cook the soup.`, press <kbd>s</kbd> and type `so`. The cursor goes to the next "so" on this line; <kbd>;</kbd> goes on to the next one, also further down. For anywhere on the screen, press <kbd>g s SPC</kbd>, type `so` and wait a moment: labels appear, and pressing a label takes you there.
5.  **Move a line.** <kbd>d d</kbd> cuts it, <kbd>p</kbd> pastes below, <kbd>P</kbd> above.
6.  **Fold.** Put the cursor inside `chop() {…}` and press <kbd>z a</kbd>. The function collapses; the same key opens it. <kbd>z m</kbd> folds everything, <kbd>z r</kbd> opens everything.
7.  **Completion.** On a new line, type `ca` and press <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup>: it becomes `carrot`, a word that already occurs in the file. Press <kbd>ESC</kbd> and remove the line with <kbd>d d</kbd>. In a graphical window Doom also shows a list of suggestions while you type; <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup> and <kbd class="i" title="Insert state">C-p</kbd><sup>i</sup> move in it and <kbd class="i" title="Insert state">RET</kbd><sup>i</sup> accepts the selected entry.
8.  **History.** You made a mess on purpose. Press <kbd>SPC s u</kbd>: a small tree of all changes opens. <kbd>h</kbd> walks back and <kbd>l</kbd> forward, and the file changes along. <kbd>RET</kbd> keeps the state you chose.

**On your own.** In `README.md`, turn `one onion` (or `one leek`) into `"one onion"` with quotes around both words. Hint: select first with <kbd>v</kbd>, then press <kbd>S</kbd> and the character.

More: [Editing text](reference/10-editing-text.md#editing-text), [Completion and snippets](reference/11-completion-and-snippets.md#completion-and-snippets).



<a id="lesson-11-managing-files"></a>

# Lesson 11. Managing files

**The idea.** To rename, move, copy or delete files you do not leave Emacs. For the file you are in, there are direct keys. For several files there is *Dired*: a folder shown as a buffer, where you mark files and then act on the marked ones. You can even edit the names as text.

**Try it.**

1.  In `shopping.txt`, press <kbd>SPC f C</kbd>. Doom asks where to copy the file. Type the name `shopping-old.txt` and press <kbd>RET</kbd>. The copy is made and opened.
2.  Press <kbd>SPC o -</kbd>. The kitchen folder opens in Dired, with the cursor on the file you came from. <kbd>j</kbd> and <kbd>k</kbd> move, <kbd>RET</kbd> opens, <kbd>-</kbd> goes to the parent folder.
3.  Put the cursor on `shopping-old.txt` and press <kbd>R</kbd>, type a new name such as `list.txt`, <kbd>RET</kbd>. <kbd>C</kbd> copies in the same way.
4.  Press <kbd>i</kbd>. The listing becomes editable. Change `list.txt` to `old.txt` just as you would change a word: <kbd>c w</kbd>. Press <kbd>ESC</kbd> once to finish typing, then <kbd>Z Z</kbd> to rename for real.
5.  Press <kbd>d</kbd> on `old.txt`: it is flagged for deletion. <kbd>x</kbd> carries it out after asking. (<kbd>u</kbd> removes a flag.)
6.  Leave with <kbd>q</kbd>.

**What you should see.** The folder is as it was at the start of the lesson.

**For the file you are in:** <kbd>SPC f R</kbd> renames or moves it, <kbd>SPC f D</kbd> deletes it, <kbd>SPC f y</kbd> copies its path.

**On your own.** Mark two files with <kbd>m</kbd> and look at what <kbd>C</kbd> offers to do with them. Cancel with <kbd>ESC</kbd>, and unmark all with <kbd>U</kbd>.

More: [Dired, the file manager](reference/13-dired-the-file-manager.md#dired-the-file-manager).



<a id="lesson-12-git-without-a-terminal"></a>

# Lesson 12. Git without a terminal

**The idea.** *Magit* shows the state of your repository as a buffer. You point at a change and press a letter to say what to do with it. Its commands are Git's own, so nothing you learn here is specific to Emacs.

**Try it.** You changed `onion` to `leek` in three files in lesson 9.

1.  In any kitchen file, press <kbd>SPC g g</kbd>. The status opens, with your files under "Unstaged changes".
2.  Put the cursor on `shopping.txt` and press <kbd>TAB</kbd>. The changes unfold: removed lines in red, added lines in green.
3.  Press <kbd>s</kbd>. The file moves to "Staged changes". <kbd>u</kbd> would move it back.
4.  Press <kbd>c</kbd>. A panel lists the kinds of commit. Press <kbd>c</kbd> again for an ordinary one.
5.  A buffer for the message opens. Press <kbd>i</kbd> if you are not in Insert mode, type `Buy leeks`, press <kbd>ESC</kbd>, then <kbd>Z Z</kbd>. The commit is made. (<kbd>Z Q</kbd> would cancel it.)
6.  Now throw away the other changes: put the cursor on "Unstaged changes", press <kbd>x</kbd> and confirm. Those files are back to the committed version.
7.  Press <kbd>l l</kbd> to see the log, <kbd>q</kbd> to go back, and <kbd>q</kbd> again to leave Magit.

**What to take away.** You do not need to remember more than <kbd>SPC g g</kbd> and <kbd>?</kbd>. The question mark lists every action Magit has.

**Without opening Magit:** <kbd>&#93; d</kbd> and <kbd>&#91; d</kbd> jump between the changed places in a file, <kbd>SPC g r</kbd> reverts the one at the cursor, <kbd>SPC g B</kbd> shows who wrote each line, and <kbd>SPC g t</kbd> lets you step through older versions of the file.

**On your own.** In one of your real projects, make your next commit from Magit. To push, press <kbd>p</kbd> and read the panel.

More: [Git](reference/14-git.md#git).



<a id="lesson-13-ask-doom"></a>

# Lesson 13. Ask Doom

**The idea.** Emacs can explain itself: every key, command and setting is documented inside the running program, and what it says is true for *your* version and configuration, which no web page can promise. People who feel at home in Emacs do not know more keys. They ask more often.

**Try it.**

| Question | Keys | Try it with |
|---|---|---|
| What does this key do? | <kbd>SPC h k</kbd> | <kbd>g c</kbd> |
| Which key runs this command? | <kbd>SPC h w</kbd> | `kill-current-buffer` |
| What keys do I have right here? | <kbd>SPC h b b</kbd> | type `window` |
| What is this command? | <kbd>SPC h f</kbd> | `projectile-find-file` |
| What is this setting, and its value? | <kbd>SPC h v</kbd> | `doom-theme` |
| What did I just press? | <kbd>SPC h l</kbd> |  |
| What was that message? | <kbd>SPC h e</kbd> |  |

1.  Press <kbd>SPC h v</kbd> and choose `doom-theme`. The panel shows the current value and what the setting means. Close it with <kbd>q</kbd>.
2.  Press <kbd>SPC h t</kbd>. Pick another theme and look at it. This lasts until you restart; the next lesson makes it permanent.
3.  In a file with code, put the cursor on a function name and press <kbd>K</kbd> for its documentation, or <kbd>g d</kbd> to go to its definition. <kbd>C-o</kbd> brings you back.

**On your own.** Something surprised you in the last lessons. Find out with <kbd>SPC h k</kbd> what that key really does.

More: [Help](reference/18-help.md#help).



<a id="lesson-14-make-it-yours"></a>

# Lesson 14. Make it yours

**The idea.** Your configuration is a folder with three files, usually `~/.config/doom` (older setups: `~/.doom.d`).

| File | What it is for | After you change it |
|---|---|---|
| `init.el` | which Doom *modules* are on | `doom sync`, then restart |
| `packages.el` | extra packages that no module provides | `doom sync`, then restart |
| `config.el` | your settings and keys | restart, or <kbd>SPC h r r</kbd> |

A *module* is a ready-made bundle: packages, sensible settings and keys. Before you install a package by hand, look whether a module already does it.

**Try it: a setting and a key.**

1.  Press <kbd>SPC f p</kbd> and choose `config.el`.
2.  Find the line that sets `doom-theme` and change it to a theme you liked in lesson 13.
3.  Change `display-line-numbers-type` from `t` to `'relative`. Lines are now numbered by their distance from the cursor, which makes <kbd>5 j</kbd> easy.
4.  At the end of the file, add these lines. The first lets you leave Insert mode by typing <kbd class="i" title="Insert state">j k</kbd><sup>i</sup> quickly, one after the other. The second adds a key of your own to the menu.
    
    ```emacs-lisp
    (setq evil-escape-key-sequence "jk")
    
    (map! :leader
          :desc "Practice folder" "o k" (cmd! (dired "~/doom-practice")))
    ```

5.  Save, and restart with <kbd>SPC q r</kbd>. Press <kbd>SPC o</kbd>: your entry is in the menu. Try <kbd class="i" title="Insert state">j k</kbd><sup>i</sup> too.

**Try it: a module.** Many people miss a file tree on the left. There is a module for it, off by default.

6.  Press <kbd>SPC f p</kbd> and choose `init.el`. Find `;;treemacs` and delete the two semicolons. Save. (<kbd>K</kbd> on a module's name opens its documentation; <kbd>SPC &#96;</kbd> brings you back.)
7.  In a terminal, run `doom sync`. If the shell does not find it, use `~/.config/emacs/bin/doom sync`.
8.  Restart Emacs and open the kitchen project. <kbd>SPC o p</kbd> now shows and hides the tree.

**When something breaks**, and one day it will: undo your last change to the configuration and run `doom sync` again. `doom doctor` looks for common problems. Keep the folder in Git from the start, so that "my last change" is something you can look up:

```sh
cd ~/.config/doom && git init && git add . && git commit -m "My Doom, day one"
```

**On your own.** Read through `init.el`. It is a menu of everything Doom can do. Switch on one module you will use this week, not ten.

More: [Configuration](reference/20-configuration.md#configuration), [Troubleshooting](reference/22-troubleshooting.md#troubleshooting).



<a id="a-working-day"></a>

# A working day

This is how the lessons fit together in practice.

-   **Morning.** Start Emacs, choose "Reload last session". Your workspaces are back. <kbd>M-1</kbd> for the first project.
-   **Look around.** <kbd>SPC SPC</kbd> for a file, <kbd>SPC s p</kbd> for a word, <kbd>g d</kbd> into a definition, <kbd>C-o</kbd> out again.
-   **Work.** <kbd>C-w v</kbd> for two files side by side, <kbd>SPC &#96;</kbd> between the last two, <kbd>SPC x</kbd> for a thought to keep.
-   **A colleague asks about another project.** <kbd>SPC p p</kbd>, answer, and <kbd>SPC TAB &#96;</kbd> back to where you were.
-   **Finish a piece.** <kbd>SPC g g</kbd>, look at the changes, <kbd>s</kbd>, <kbd>c c</kbd>, <kbd>Z Z</kbd>.
-   **Evening.** <kbd>SPC q q</kbd>. Doom offers to save what you forgot and remembers the rest.



<a id="the-one-page-cheat-sheet"></a>

# The one-page cheat sheet

| I want to… | Keys |
|---|---|
| see the menu / find a command | <kbd>SPC</kbd> / <kbd>SPC :</kbd> |
| get out of anything | <kbd>ESC</kbd>, <kbd>C-g</kbd> |
| open a file / a recent one / in project | <kbd>SPC f f</kbd> / <kbd>SPC f r</kbd> / <kbd>SPC SPC</kbd> |
| save / close the buffer | <kbd>SPC f s</kbd> / <kbd>SPC b k</kbd> |
| switch buffer / to the previous one | <kbd>SPC ,</kbd> / <kbd>SPC &#96;</kbd> |
| open a project | <kbd>SPC p p</kbd> |
| split right / down | <kbd>C-w v</kbd> / <kbd>C-w s</kbd> |
| move between windows | <kbd>C-w h</kbd> <kbd>C-w j</kbd> <kbd>C-w k</kbd> <kbd>C-w l</kbd> |
| close a window / undo the layout | <kbd>C-w c</kbd> / <kbd>C-w u</kbd> |
| hide and show the last panel | <kbd>SPC &#126;</kbd> |
| workspace 1, 2, 3… / the previous one | <kbd>M-1</kbd> <kbd>M-2</kbd> <kbd>M-3</kbd> / <kbd>SPC TAB &#96;</kbd> |
| search the file / the project | <kbd>SPC s s</kbd> / <kbd>SPC s p</kbd> |
| go to a definition / come back | <kbd>g d</kbd> / <kbd>C-o</kbd> |
| undo / redo | <kbd>u</kbd> / <kbd>C-r</kbd> |
| comment a line | <kbd>g c c</kbd> |
| manage files | <kbd>SPC o -</kbd> |
| use Git | <kbd>SPC g g</kbd> |
| ask what a key does | <kbd>SPC h k</kbd> |
| edit my configuration | <kbd>SPC f p</kbd> |
| come back tomorrow | <kbd>SPC q q</kbd>, then <kbd>SPC q l</kbd> |



<a id="what-next"></a>

# What next

-   **Give it two weeks.** Pick three keys from the cheat sheet that you do not use yet, and use only those for a couple of days. Then pick three more.
-   **Keep the [reference](reference/README.md) open in a tab.** Look things up when you need them; do not read it from start to end.
-   **Write code?** Read [Working with code](reference/12-working-with-code.md#working-with-code) and switch on the module for your language.
-   **Take notes or plan your work?** Learn Org mode, which is where many people find the reason to stay. Doom's keys for it start with <kbd>SPC n</kbd> and <kbd>SPC m</kbd>.

*This tutorial was written by Claude Opus 5.6 (Anthropic). [What was checked, and how](reference/25-about-this-reference.md#about-this-reference).*
