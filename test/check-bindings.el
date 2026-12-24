;;; check-bindings.el --- compare the guide with a running Doom Emacs -*- lexical-binding: t; -*-
;; For every table row "KEYS | description | COMMAND" in the reference, checks
;; that each key runs that command in the right buffer and Evil state.  Rows
;; without a command, and keys in the running text, must at least be bound.
;; Usage: test/run.sh   (writes test/report.txt, exits non-zero on mismatch)

(defvar gc-root (file-name-directory (directory-file-name (file-name-directory (or load-file-name buffer-file-name)))))
(defvar gc-dir (file-name-as-directory (make-temp-file "doom-guide-" t)))
(defvar gc-lines nil)
(defvar gc-bad 0)
(defvar gc-n 0)
(setq coding-system-for-write 'utf-8)

;; Optional modules that put another command on the same key.
(defconst gc-variants
  '((+workspace:switch-next . +tabs:next-or-goto) (+workspace:switch-previous . +tabs:previous-or-goto)
    (visual-line-mode . +word-wrap-mode) (evil-window-next . ace-window)))

(defun gc-norm (cmd)
  (while (and (symbolp cmd) (fboundp cmd) (symbolp (symbol-function cmd)) (symbol-function cmd))
    (setq cmd (symbol-function cmd)))
  cmd)

(defun gc-keys (s)
  "Return ((KIND . KEY)...) for the key macros in S."
  (let ((i 0) res)
    (while (string-match "{{{\\([iv]?kbd\\)(\\(.*?\\))}}}" s i)
      (setq i (match-end 0))
      (push (cons (match-string 1 s) (string-replace "\\," "," (match-string 2 s))) res))
    (nreverse res)))

(defun gc-items ()
  "Return (FILE LINE CONTEXT NEEDS KIND KEY COMMAND) for every key in the guide."
  (let (res)
    (dolist (file '("doom-emacs-tutorial.org" "doom-emacs-reference.org"))
      (with-temp-buffer
        (insert-file-contents (expand-file-name file gc-root))
        (let ((ctx "text") (chapter "text") needs (line 0) top)
          (while (not (eobp))
            (setq line (1+ line))
            (let ((l (buffer-substring-no-properties (point) (line-end-position))))
              (cond ((string-match "\\`\\* " l) (setq ctx "text" chapter "text" needs nil top t))
                    ((string-match "\\`\\*+ " l) (setq ctx chapter needs nil top nil))
                    ((string-match "\\`:KEYS: +\\(.+\\)" l) (setq ctx (match-string 1 l)) (when top (setq chapter ctx)))
                    ((string-match "\\`:NEEDS: +\\(.+\\)" l) (setq needs (car (read-from-string (concat "(" (match-string 1 l) ")"))))))
              (let* ((cells (and (string-prefix-p "|" l) (split-string (string-trim l "| *" " *|") " *| *")))
                     (cmd (and cells (> (length cells) 2) (string-match "\\`~\\([^~ ]+\\)~\\'" (car (last cells)))
                               (intern (match-string 1 (car (last cells))))))
                     (first (and cmd (gc-keys (car cells))))
                     ;; a "Needs" column names the module of a single row
                     (needs (or needs (seq-some (lambda (c) (and (string-match "\\`~\\(:[a-z]+ [^~]+\\)~\\'" c)
                                                                 (car (read-from-string (concat "(" (match-string 1 c) ")")))))
                                                (cdr cells)))))
                (dolist (k first) (push (list file line ctx needs (car k) (cdr k) cmd) res))
                (dolist (k (gc-keys (if cmd (string-join (cdr cells) " ") l)))
                  (push (list file line ctx needs (car k) (cdr k) nil) res))))
            (forward-line 1)))))
    (nreverse res)))

(defun gc-vec (key)
  (let ((g key))
    (dolist (r '(("S-TAB" . "<backtab>") ("RET" . "<return>") ("TAB" . "<tab>") ("ESC" . "<escape>")))
      (let ((case-fold-search nil)) (setq g (replace-regexp-in-string (concat "\\_<" (car r) "\\_>") (cdr r) g t t))))
    (setq g (replace-regexp-in-string "\\([CMS]-\\)+<" (lambda (m) (concat "<" (substring m 0 -1))) g t t))
    (setq g (replace-regexp-in-string "<<" "<" g))
    (delq nil (list (ignore-errors (kbd g)) (ignore-errors (kbd key))))))

(defun gc-found (key)
  "Commands bound to KEY here, before and after remapping."
  (let (found)
    (dolist (v (gc-vec key))
      (dolist (raw '(t nil))
        (let ((b (condition-case nil (key-binding v nil raw) (error nil))))
          (when (and b (not (numberp b))) (push b found)))))
    found))

(defun gc-strip (key)
  "Remove numeric counts and SPC u from the start of KEY."
  (setq key (replace-regexp-in-string "\\`SPC u \\(?:SPC\\)" "SPC" key))
  (replace-regexp-in-string "\\`[1-9][0-9]* \\([^ ]\\)" "\\1" key))

(defun gc-bound (key)
  "Non-nil if KEY, or an operator plus target or argument in KEY, is bound."
  (or (gc-found key)
      (let* ((parts (split-string key " " t)) (n (1- (length parts))) ok)
        (while (and (> n 0) (not ok))
          (let* ((head (string-join (seq-take parts n) " ")) (rest (string-join (seq-drop parts n) " "))
                 (b (seq-find #'commandp (gc-found head))))
            (when (and b (symbolp b))
              (setq ok (cond ((evil-get-command-property b :operator-block) t)
                             ((or (string-match-p "\\`\\(?:evil-\\(?:delete\\|change\\|yank\\|indent\\|surround.*\\|[Ss]urround.*\\|record-macro\\|execute-macro\\|set-marker\\|goto-mark.*\\|use-register\\|exchange\\|lion.*\\|find.*\\|execute-in-emacs-state\\|repeat.*\\)\\|magit-.*\\|+eval:region\\|evilnc-comment-operator\\|+evil:narrow-buffer\\|+format:region\\)\\'" (symbol-name b)))
                              (list b rest)))))
            (setq n (1- n))))
        ok)
      ;; targets such as "i w" live in the operator-pending map
      (let ((m (list evil-inner-text-objects-map evil-outer-text-objects-map)))
        (and (string-match "\\`\\([ia]\\) \\(.\\)\\'" key)
             (lookup-key (nth (if (equal (match-string 1 key) "i") 0 1) m) (match-string 2 key))))))

(defun gc-note (status item info)
  (pcase-let ((`(,file ,line ,ctx ,_ ,_ ,key ,cmd) item))
    (setq gc-n (1+ gc-n))
    (when (equal status "BAD") (setq gc-bad (1+ gc-bad)))
    (push (format "%-5s %s:%-5d %-10s %-16s %-46s %s" status (if (string-match-p "tutorial" file) "tut" "ref") line ctx key (or cmd "") (or info "")) gc-lines)))

(defun gc-check (item)
  (pcase-let* ((`(,_ ,_ ,_ ,_ ,_ ,key0 ,cmd) item) (key (gc-strip key0)))
    (if cmd
        (let ((found (gc-found key)) (want (gc-norm cmd)))
          (if (seq-some (lambda (b) (or (eq b cmd) (and b (eq b (cdr (assq cmd gc-variants)))) (and (symbolp b) (eq (gc-norm b) want)))) found)
              (if (or (fboundp cmd) (autoloadp cmd)) (gc-note "ok" item nil)
                (gc-note "BAD" item "the command does not exist"))
            (gc-note "BAD" item (truncate-string-to-width (format "%S" found) 90))))
      (if (gc-bound key) (gc-note "bound" item nil) (gc-note "????" item nil)))))

(defun gc-make-files ()
  (let ((default-directory gc-dir))
    (write-region "#!/bin/sh\n# Cook the soup.\nchop() {\n    echo \"chopping $1\"\n}\nchop onion\n" nil "soup.sh" nil 0)
    (write-region "(defun a (b) (car b))\n" nil "a.el" nil 0)
    (write-region "a\n<<<<<<< HEAD\nb\n=======\nc\n>>>>>>> x\n" nil "merge.txt" nil 0)
    (call-process "git" nil nil nil "init" "-q")
    (call-process "git" nil nil nil "add" ".")
    (call-process "git" nil nil nil "-c" "user.name=T" "-c" "user.email=t@example.com" "commit" "-qm" "x")
    (write-region "chop leek\n" nil "soup.sh" t 0)))

(defun gc-state (kind)
  (pcase kind ("ikbd" (evil-insert-state)) ("vkbd" (evil-visual-state)) (_ (evil-normal-state))))

(defun gc-run-context (ctx items)
  (let ((groups (seq-group-by (lambda (i) (nth 4 i)) items)))
    (pcase ctx
      ("minibuffer"
       (let ((enable-recursive-minibuffers t))
         (minibuffer-with-setup-hook
             (:append (lambda () (vertico--exhibit) (mapc #'gc-check items)
                        (run-with-timer 0 nil #'abort-recursive-edit)))
           (condition-case nil (find-file (read-file-name "x: " gc-dir)) (quit nil)))))
      (_
       (pcase ctx
         ("text" (find-file (expand-file-name "soup.sh" gc-dir)))
         ("conflict" (find-file (expand-file-name "merge.txt" gc-dir)) (smerge-mode 1))
         ("elisp" (find-file (expand-file-name "a.el" gc-dir)))
         ("dired" (dired gc-dir))
         ("ibuffer" (ibuffer))
         ("magit" (magit-status-setup-buffer gc-dir))
         ("treemacs" (find-file (expand-file-name "soup.sh" gc-dir)) (treemacs-add-and-display-current-project-exclusively) (treemacs-select-window) (set-buffer (window-buffer (treemacs-get-local-window)))))
       (if (equal ctx "treemacs")
           (mapc #'gc-check items)
         (dolist (g groups) (gc-state (car g)) (mapc #'gc-check (cdr g))
                 (when (bound-and-true-p evil-local-mode) (evil-normal-state))))))))

(defun gc-run ()
  (condition-case err
      (progn
        (gc-make-files)
        (find-file (expand-file-name "soup.sh" gc-dir))
        (run-hooks 'doom-first-input-hook)
        (dolist (f '(evil-easymotion evil-snipe corfu embark vertico wgrep persp-mode magit magit-files smerge-mode org org-agenda org-roam org-roam-dailies eglot dape)) (require f nil t))
        (let (todo)
          (dolist (i (gc-items))
            (let ((needs (nth 3 i)))
              (if (and needs (not (if (nth 2 needs) (doom-module-active-p (car needs) (cadr needs) (nth 2 needs))
                                    (doom-module-active-p (car needs) (cadr needs)))))
                  (gc-note "skip" i "module is off")
                (push i todo))))
          (dolist (g (seq-group-by (lambda (i) (nth 2 i)) (nreverse todo)))
            (condition-case e (gc-run-context (car g) (cdr g))
              (error (setq gc-bad (1+ gc-bad)) (push (format "ERROR in %s: %S" (car g) e) gc-lines))))))
    (error (setq gc-bad (1+ gc-bad)) (push (format "ERROR %S" err) gc-lines)))
  (let ((c (lambda (s) (seq-count (lambda (l) (string-prefix-p s l)) gc-lines))))
    (push (format "\n%d keys: %d run the command named in the table, %d are bound, %d to look at by hand, %d skipped, %d mismatches (Emacs %s, Doom %s)"
                  gc-n (funcall c "ok") (funcall c "bound") (funcall c "????") (funcall c "skip") gc-bad emacs-version (if (fboundp (quote doom-version)) (doom-version) "?"))
          gc-lines))
  (with-temp-file (expand-file-name "test/report.txt" gc-root) (insert (string-join (nreverse gc-lines) "\n") "\n"))
  (let ((kill-emacs-hook nil)) (kill-emacs (if (> gc-bad 0) 1 0))))
(run-with-timer 3 nil #'gc-run)
