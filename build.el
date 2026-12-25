;;; build.el --- build docs/*.html, tutorial.md and reference/*.md -*- lexical-binding: t; -*-
;; Usage: emacs --batch -l build.el      (needs Org 9.7 or later)
(require 'org) (require 'ox-html) (require 'ox-md) (require 'cl-lib)
(setq org-confirm-babel-evaluate nil make-backup-files nil coding-system-for-write 'utf-8 coding-system-for-read 'utf-8
      org-html-htmlize-output-type nil org-html-validation-link nil org-html-with-latex nil org-html-prefer-user-labels t
      org-html-table-default-attributes nil org-html-head-include-default-style nil org-html-head-include-scripts nil)
(defconst b-dir (file-name-directory (or load-file-name buffer-file-name)))
(defconst b-css (with-temp-buffer (insert-file-contents (expand-file-name "docs/style.css" b-dir)) (buffer-string)))
(defconst b-top '(("ref" . "doom-emacs-reference") ("tut" . "learn-doom-emacs")))
(defvar b-doc nil "Document being exported: \"tut\" or \"ref\".")
(defvar b-ids nil "Alist of document to its section ids; for the reference (ID . CHAPTER-FILE).")

(defun b-slug (s) (string-trim (replace-regexp-in-string "[^a-z0-9]+" "-" (downcase s)) "-" "-"))
(defun b-plain (s) (replace-regexp-in-string "{{{[a-z]+(\\(.*?\\))}}}" "\\1" s))

(defun b-set-ids ()
  "Give every heading a readable, stable anchor; return (ID . CHAPTER-FILE) pairs."
  (let ((seen (list "table-of-contents" "content")) res (n 0) file)
    (org-map-entries
     (lambda ()
       (let* ((title (b-plain (org-get-heading t t t t))) (base (b-slug title)) (id base) (i 1))
         (while (member id seen) (setq i (1+ i) id (format "%s-%d" base i)))
         (push id seen)
         (when (= 1 (org-current-level)) (setq n (1+ n) file (format "%02d-%s.md" n base)))
         (push (cons id file) res)
         (org-entry-put nil "CUSTOM_ID" id))))
    res))

(defun b-link (doc)
  "Return the exporter of links to sections of DOC."
  (lambda (path desc backend _info)
    (let* ((top (equal path (cdr (assoc doc b-top)))) (hit (assoc path (cdr (assoc doc b-ids)))))
      (unless (or top hit) (error "Broken link %s:%s" doc path))
      (if (memq backend '(md guide-md))
          (let ((from-ref (equal b-doc "ref")))
            (format "[%s](%s)" desc
                    (cond ((equal doc "tut") (concat (if from-ref "../" "") "tutorial.md" (if top "" (concat "#" path))))
                          (top (if from-ref "README.md" "reference/README.md"))
                          (t (format "%s%s#%s" (if from-ref "" "reference/") (cdr hit) path)))))
        (format "<a href=\"%s%s\">%s</a>"
                (if (equal doc b-doc) "" (if (equal doc "ref") "doom-emacs-reference.html" "doom-emacs-tutorial.html"))
                (if top (if (equal doc b-doc) "#" "") (concat "#" path)) desc)))))
(org-link-set-parameters "ref" :export (b-link "ref"))
(org-link-set-parameters "tut" :export (b-link "tut"))

(defun b-src-block (block _contents _info)
  (format "```%s\n%s```\n" (or (org-element-property :language block) "")
          (org-remove-indentation (org-element-property :value block))))
(defun b-headline (h contents info)
  (let ((md (org-md-headline h contents info)) (id (org-element-property :CUSTOM_ID h)))
    (when md
      (setq md (replace-regexp-in-string (format "\\`\\(?:\n*<a id=\"%s\"></a>\n+\\)" (regexp-quote id)) "" md t t))
      (concat (when (= 1 (org-export-get-relative-level h info)) (format "\n\x01%s\n" id))
              (format "\n<a id=\"%s\"></a>\n\n" id) (string-trim-left md)))))
(defun b-md-table (table contents info)
  "GitHub table instead of HTML."
  (if (eq (org-element-property :type table) 'org)
      (let ((rows nil) head)
        (org-element-map table 'table-row
          (lambda (row)
            (when (eq (org-element-property :type row) 'standard)
              (push (org-element-map row 'table-cell
                      (lambda (c) (string-replace "\n" " " (string-replace "|" "\\|" (string-trim (org-export-data (org-element-contents c) info))))))
                    rows)))
          info)
        (setq rows (nreverse rows) head (car rows))
        (concat "| " (string-join head " | ") " |\n|" (apply #'concat (make-list (length head) "---|")) "\n"
                (mapconcat (lambda (r) (concat "| " (string-join r " | ") " |")) (cdr rows) "\n") "\n"))
    contents))
;; The text of an example block may lack the final newline, which would glue the
;; closing fence to the last line and break the page on GitHub.
(defun b-example-block (block _contents _info)
  (format "```\n%s\n```\n" (string-trim-right (car (org-export-unravel-code block)) "\n+")))
(org-export-define-derived-backend 'guide-md 'md
  :translate-alist '((headline . b-headline) (src-block . b-src-block) (table . b-md-table)
                     (example-block . b-example-block)))

(defun b-prepare (file)
  (insert-file-contents (expand-file-name file b-dir))
  (goto-char (point-min))
  ;; characters that HTML or Markdown would misread inside key names
  (while (re-search-forward "{{{[iv]?kbd(\\(.*?\\))}}}" nil t)
    (replace-match (replace-regexp-in-string "[]<>&`*_~[|\\\\^]\\(,\\)?"
                                             (lambda (m) (if (equal m "\\,") m (concat (format "&#%d;" (aref m 0)) (substring m 1))))
                                             (match-string 1) t t)
                   t t nil 1))
  (org-mode))
(defun b-export (backend plist)
  (org-export-as backend nil nil nil plist))

(defconst b-src '(("tut" . "doom-emacs-tutorial.org") ("ref" . "doom-emacs-reference.org")))
(dolist (d b-src)
  (with-temp-buffer (b-prepare (cdr d)) (push (cons (car d) (b-set-ids)) b-ids)))

;;; Web pages
(dolist (d b-src)
  (setq b-doc (car d))
  (with-temp-buffer
    (b-prepare (cdr d)) (b-set-ids)
    (let ((out (b-export 'html (list :html-head (concat "<style>\n" b-css "</style>") :html-postamble nil)))
          (nav (if (equal b-doc "tut")
                   "<nav class=\"top\"><strong>Doom tutorial</strong> <a href=\"doom-emacs-reference.html\">Doom reference</a> <a href=\"https://piakbt.github.io/doom-org-guide/\">Org guide</a> <a href=\"https://piakbt.github.io/doom-org-manual/\">Org manual</a> <a href=\"https://piakbt.github.io/doom-org-roam-manual/\">Org-roam manual</a></nav>"
                 "<nav class=\"top\"><a href=\"doom-emacs-tutorial.html\">Doom tutorial</a> <strong>Doom reference</strong> <a href=\"https://piakbt.github.io/doom-org-guide/\">Org guide</a> <a href=\"https://piakbt.github.io/doom-org-manual/\">Org manual</a> <a href=\"https://piakbt.github.io/doom-org-roam-manual/\">Org-roam manual</a></nav>")))
      (setq out (string-replace "<body>" (if (equal b-doc "ref") "<body class=\"ref\">" "<body>") out))
      (setq out (replace-regexp-in-string "<div id=\"content\"[^>]*>" (lambda (m) (concat m "\n" nav)) out t t))
      (with-temp-file (expand-file-name (concat "docs/" (file-name-base (cdr d)) ".html") b-dir) (insert (string-trim out) "\n")))))
(with-temp-file (expand-file-name "docs/index.html" b-dir)
  (insert "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n<meta charset=\"utf-8\">\n<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n<title>Doom Emacs guide</title>\n<style>\n" b-css "</style>\n</head>\n<body>\n<div id=\"content\">\n<h1 class=\"title\">Doom Emacs guide</h1>\n<p><a href=\"doom-emacs-tutorial.html\"><strong>Tutorial</strong></a>: fourteen short lessons, from the first start to daily work.</p>\n<p><a href=\"doom-emacs-reference.html\"><strong>Reference</strong></a>: buffers, windows, panels, workspaces, search, Git, configuration, and every key of the leader menu.</p>\n<h2>Related guides</h2>\n<p><a href=\"https://piakbt.github.io/doom-org-guide/\"><strong>Org guide</strong></a>: Org mode in brief, with Doom's keys.</p>\n<p><a href=\"https://piakbt.github.io/doom-org-manual/\"><strong>Org manual</strong></a>: the full reference for Org mode.</p>\n<p><a href=\"https://piakbt.github.io/doom-org-roam-manual/\"><strong>Org-roam manual</strong></a>: linked notes.</p>\n</div>\n</body>\n</html>\n"))

;;; Markdown
(defun b-md (doc)
  (setq b-doc doc)
  (with-temp-buffer (b-prepare (cdr (assoc doc b-src))) (b-set-ids) (b-export 'guide-md nil)))
(with-temp-file (expand-file-name "tutorial.md" b-dir)
  (insert "# Learn Doom Emacs\n\nA step-by-step tutorial for everyday work. The [reference](reference/README.md) goes with it.\n\n"
          (string-trim (replace-regexp-in-string "\x01.*\n" "" (b-md "tut"))) "\n"))
;; The reference is long: one file per chapter.
(let* ((dir (expand-file-name "reference/" b-dir)) (parts (split-string (b-md "ref") "\x01"))
       (files (mapcar (lambda (p) (let ((id (car (split-string p "\n"))))
                                    (list (cdr (assoc id (cdr (assoc "ref" b-ids)))) p id)))
                      (cdr parts)))
       (title (lambda (f) (if (string-match "^# \\(.*\\)$" (nth 1 f)) (match-string 1 (nth 1 f)) (nth 2 f)))))
  (mapc #'delete-file (directory-files dir t "\\.md\\'"))
  (with-temp-file (expand-file-name "README.md" dir)
    (let ((intro (car parts)))
      (insert "# Doom Emacs Reference\n\n"
              ;; the introduction follows the generated table of contents
              (string-trim (if (string-match "This is a book" intro) (substring intro (match-beginning 0)) intro))
              "\n\n## Chapters\n\n"
              (mapconcat (lambda (f) (format "- [%s](%s)" (funcall title f) (car f))) files "\n") "\n")))
  (cl-loop for f in files for i from 0 do
           (let ((prev (and (> i 0) (nth (1- i) files))) (next (nth (1+ i) files)))
             (with-temp-file (expand-file-name (car f) dir)
               (insert (string-trim (string-join (cdr (split-string (nth 1 f) "\n")) "\n")) "\n\n---\n\n"
                       (string-join (delq nil (list (and prev (format "[← %s](%s)" (funcall title prev) (car prev))) "[Contents](README.md)"
                                                    (and next (format "[%s →](%s)" (funcall title next) (car next)))))
                                    " · ")
                       "\n")))))
