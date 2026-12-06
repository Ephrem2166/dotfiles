;;; ef-org.el ---  -*- lexical-binding: t; no-byte-compile: t; -*-
;;; Commentary:
;;; Code:

(defgroup ef/org nil "Personal Org Configuration" :group 'org)

(defvar ef/org-directory (expand-file-name "~/Org/")
  "Root directory for Org files."
  )
;;; Hooks
(defun ef/org-mode-hooks ()
  "Various modes to run in org mode."
  ;;  (setq-local line-spacing 1)
  (setq-local line-spacing (if (bound-and-true-p org-modern-mode) 0.4 0.0))
  (setq-local fill-column 120)
  (setq-local evil-auto-indent nil)
  ;; Toggle automatic line breaking (Auto Fill mode).
  (auto-fill-mode 1)
  (visual-line-mode 1)
  (display-line-numbers-mode -1)
  (prettify-symbols-mode 1)

  ;; default `org-indent-line' inserts extra spaces at the beginning of lines
  (setq-local indent-line-function 'indent-relative)
  (setq-local truncate-lines nil)
  (setq-local word-wrap t)
  ;; It conflicts with org-modern block prettification
  ;; Use it with org-modern-indent
  ;; (org-indent-mode 1)
  ;; (truncate-lines 1)
  ;; (center-document-mode 1)
  ;; (org-display-inline-images 1)
  ;; It messes with org-table
  ;; (variable-pitch-mode)
  ;; (lambda () (setq-local line-spacing 0.2 fill-column 100))
  ;; display wrapped lines instead of truncated lines
  ;; (toc-org-enable)
  ;; Prevent flickering when org indent is enabled
  ;; (show-paren-mode nil)
  (abbrev-mode 1)
  ;; Disable automatic flyspell for Org-mode
  (when (bound-and-true-p flyspell-mode)
    (flyspell-mode -1)))

(add-hook 'org-mode-hook #'ef/org-mode-hooks)



;;; Variable Pitch Mode
;; (defun my/enable-variable-pitch-mode ()
;;   "Enable variable-pitch-mode for relevant org-mode text."
;;   (variable-pitch-mode 1)
;;   (set-face-attribute 'variable-pitch nil
;; 					  :family "Iosevka Aile"
;; 					  :height 120)
;;   ;; keep code related stuff clean
;;   (dolist (face '(org-block
;; 				  org-block-begin-line
;; 				  org-block-end-line
;; 				  org-checkbox
;; 				  org-code
;; 				  org-date
;; 				  org-document-title
;; 				  org-document-info-keyword
;; 				  org-drawer
;; 				  org-formula
;; 				  org-meta-line
;; 				  org-table
;; 				  org-special-keyword
;; 				  org-verbatim
;; 				  ;; Others
;; 				  line-number
;; 				  line-number-current-line
;; 				  ))
;; 	(set-face-attribute face nil :inherit 'fixed-pitch)))
;;
;; (add-hook 'org-mode-hook #'my/enable-variable-pitch-mode)

;; ;;; Variable Pitch Mode 2
;; (use-package org
;;   :ensure nil
;;   :config
;;   (custom-set-faces '(org-level-1 ((t (:inherit variable-pitch :weight medium :height 1.3))))
;;                     '(org-level-2 ((t (:inherit variable-pitch :weight medium :height 1.2))))
;;                     '(org-level-3 ((t (:inherit variable-pitch :weight medium :height 1.1))))
;;                     '(org-level-4 ((t (:inherit variable-pitch :weight medium :height 1.0))))
;;                     '(org-level-5 ((t (:inherit variable-pitch :weight medium :height 1.0))))
;;                     '(org-level-6 ((t (:inherit variable-pitch :weight medium :height 1.0))))
;;                     '(org-level-7 ((t (:inherit variable-pitch :weight medium :height 1.0))))
;;                     '(org-level-8 ((t (:inherit variable-pitch :weight medium :height 1.0))))
;;                     '(org-document-title ((t (:weight bold :height 2.1))))
;;                     ;; Ensure that anything that should be fixed-pitch in Org files appears that way
;;                     '(org-block ((t (:inherit fixed-pitch))))
;;                     '(org-table ((t (:inherit fixed-pitch))))
;;                     '(org-formula ((t (:inherit fixed-pitch))))
;;                     '(org-code ((t (:inherit fixed-pitch))))
;;                     '(org-special-keyword ((t (:inherit (font-lock-comment-face fixed-pitch)))))
;;                     '(org-meta-line ((t (:inherit (font-lock-comment-face fixed-pitch)))))
;;                     '(org-todo ((t (:inherit fixed-pitch))))
;;                     '(org-done ((t (:inherit fixed-pitch))))
;;                     '(org-headline-done ((t (:inherit variable-pitch :strike-through t))))
;;                     '(org-checkbox ((t (:inherit fixed-pitch))))
;;                     '(org-checkbox-statistics-todo ((t (:inherit fixed-pitch))))
;;                     '(org-checkbox-statistics-done ((t (:inherit fixed-pitch)))))
;;   )

;;; General Settings
;;;; Org SRC Code Block in monospace font
;; (use-package org
;;   :ensure nil
;;   :config
;;   (defun my-adjoin-to-list-or-symbol (element list-or-symbol)
;;     (let ((list (if (not (listp list-or-symbol))
;;                     (list list-or-symbol)
;;                   list-or-symbol)))
;;       (require 'cl-lib)
;;       (cl-adjoin element list)))
;;
;;   (eval-after-load "org"
;;     '(mapc
;;       (lambda (face)
;;         (set-face-attribute
;;          face nil
;;          :inherit
;;          (my-adjoin-to-list-or-symbol
;;           'fixed-pitch
;;           (face-attribute face :inherit))))
;;       (list 'org-code 'org-block
;;             ;; 'org-table 'org-block-background
;;             )))
;;   )

;;; Org General Settings
(use-package org
  :ensure nil
  ;; :defer-incrementally (calendar find-func format-spec org-macs org-compat org-faces org-entities
  ;;   							 org-list org-pcomplete org-src org-footnote org-macro ob org org-agenda
  ;;   							 org-capture)
  :init
  (setq org-directory ef/org-directory)
  (unless (file-exists-p org-directory)
    (mkdir org-directory t)
    )
  ;; (setq-default org-directory "~/Org/")
  :config
  ;; General Settings
  (setq org-imenu-depth 7)
  (setq org-startup-folded t)

  ;; Editing and Appearance
  (setq org-hide-leading-stars t)
  (setq org-hide-emphasis-markers t)
  ;; Macro Replacement
  (setq org-hide-macro-markers t)


  ;;(setq org-odd-levels-only nil)
  (setq org-special-ctrl-a/e t)
  (setq org-special-ctrl-k nil)
  (setq org-return-follows-link t)
  ;; (setq org-blank-before-new-entry t)

  ;; Leave an empty line between folded subtrees
  (setq org-cycle-separator-lines 1)

  ;; Some characters to choose from: …, ⤵, ▼, ↴, ⬎, ⤷, and ⋱
  (setq org-ellipsis "⮧")

  (setq org-insert-heading-respect-content t)
  (setq org-fold-catch-invisible-edits 'show-and-error)
  (setq org-tags-column 0)
  (setq org-M-RET-may-split-line '((default . nil)))

  (setq org-loop-over-headlines-in-active-region 'start-level)

  ;; Automatically change the list bullets when you change list levels
  (setq org-list-demote-modify-bullet '(("+" . "-")
                                        ("*" . "-")
                                        ("1." . "-")
                                        ("1)" . "-")
                                        ("A)" . "-")
                                        ("B)" . "-")
                                        ("a)" . "-")
                                        ("b)" . "-")
                                        ("A." . "-")
                                        ("B." . "-")
                                        ("a." . "-")
                                        ("b." . "-")))


  ;; (setq org-highlight-latex-and-related nil)
  (setq org-highlight-latex-and-related '(native))

  ;; Keywords
  (setq org-hidden-keywords nil)

  ;; Startup
  (setq org-startup-align-all-tables t)
  ;; Required by org-modern-indent (it hooks into `org-indent-mode')
  (setq org-startup-indented t)
  (setq org-startup-with-inline-images t)
  (setq org-startup-with-latex-preview nil)
  (setq org-startup-shrink-all-tables t)
  ;; Pretty
  (setq org-pretty-entities t)
  (setq org-pretty-entities-include-sub-superscripts nil)
  (setq org-use-sub-superscripts nil)
  ;; Image
  (setq org-image-actual-width 700)
  (setq org-image-align 'center)

  ;; Blank line before new entry
  (setq org-blank-before-new-entry
        '(
          (heading . t)
          (plain-list-item . auto)
          ))

  ;; Allow a, A, a) and A) as list elements
  (setq org-list-allow-alphabetical t)

  ;; Better lists
  (setq org-list-indent-offset 1)

  ;; Shift selct
  (setq org-support-shift-select 'always)
  ;; M-x org-speed-command-help
  (setq org-use-speed-commands t)
  )

;;; Org Faces
(use-package org-faces
  :ensure nil
  :config
  (setq org-priority-faces
        '((?A . error)
          (?B . warning)
          (?C . success)))
  (setq org-fontify-emphasized-text t)
  (setq org-fontify-todo-headline nil)
  (setq org-fontify-done-headline t)
  (setq org-fontify-quote-and-verse-blocks t)
  (setq org-fontify-whole-heading-line nil)
  (setq org-fontify-whole-block-delimiter-line t)
  ;; Force source / code / table text to fixed-pitch while preserving
  ;; any existing inheritance.
  (dolist (face '(org-code org-block org-verbatim org-table org-formula
                           org-special-keyword org-property-value
                           org-document-info-keyword))
    (let ((cur (face-attribute face :inherit)))
      (when (eq cur 'unspecified) (setq cur nil))
      (setq cur (if (listp cur) cur (list cur)))
      (cl-pushnew 'fixed-pitch cur)
      (set-face-attribute face nil :inherit cur))))


;;;  FIXME  Autoinsertion for Org
(use-package org
  :ensure nil
  :init
  (define-auto-insert
    'org-mode
    '((lambda ()
        (and buffer-file-name
             (string-prefix-p (expand-file-name "~/Org/")
                              (expand-file-name buffer-file-name))))
      ;; Metadata
      "#+TITLE: " (if noninteractive "" (read-string "Title: ")) "\n"
      "#+AUTHOR: " (or (user-full-name) "") "\n"
      (if (and (not noninteractive) (y-or-n-p "Add date? "))
          (concat "#+DATE: " (format-time-string "%Y-%m-%d") "\n")
        "")
      (if (and (not noninteractive) (y-or-n-p "Add filetags? "))
          (concat "#+FILETAGS: :" (read-string "Tags: ") ":\n")
        "")
      (if (and (not noninteractive) (y-or-n-p "Override startup folding? "))
          (concat "#+STARTUP: "
                  (completing-read "Startup: "
                                   '("content" "overview" "showall" "show2levels" "fold"))
                  "\n")
        "")
      ;; Body
      "\n"
      _ "\n")))




;;; Org Num
;; (use-package org-num
;;   :ensure nil
;;   :custom
;;   (org-num-face 'fixed-pitch)
;;   (org-num-skip-commented t)
;;   (org-num-skip-footnotes t)
;;   (org-num-skip-unnumbered t))


                                        ;Org Indent
;; (use-package org
;;   :ensure nil
;;   :config
;;   (setq org-adapt-indentation nil)
;;   (setq org-indent-mode-turns-off-org-adapt-indentation nil)
;;   (setq org-indent-mode-turns-on-hiding-stars nil)
;;   (setq org-indent-indentation-per-level 2))

;;; Org Todo and Refile
(use-package org
  :ensure nil
  :config
  (setq org-refile-targets
        '((org-agenda-files . (:maxlevel . 2))
          (nil . (:maxlevel . 2))))
  (setq org-refile-use-outline-path t)
  (setq org-refile-allow-creating-parent-nodes 'confirm)
  (setq org-refile-use-cache t)
  (setq org-reverse-note-order nil)
  (setq org-enforce-todo-dependencies t)
  (setq org-enforce-todo-checkbox-dependencies t)
  )

;;; ORG TODO Appearance
(use-package org
  :ensure nil
  :config
  (setq org-todo-keywords
        ;; Letters in parentheses are the fast-selection keys
        ;; (required by `org-use-fast-todo-selection').
        '((sequence "TODO(t)" "IN-PROGRESS(i)" "|" "DONE(d)" "CANCELED(c)")
          (sequence "TOREAD(r)" "|" "READ(R)")
          (sequence "TOWATCH(w)" "|" "WATCHED(W)")
          ))


  (setq org-todo-keyword-faces
        '(("TODO" . "#BF616A")        ;; Polar Night Red
          ("NEXT" . "#D08770")
          ("IN-PROGRESS" . "#EBCB8B") ;; Nordic Yellow
          ("WAITING" . "#B48EAD")     ;; Nordic Purple
          ("HOLD" . "#4C566A")        ;; Dark Gray (Polar Night)
          ("DONE" . "#A3BE8C")        ;; Nordic Green
          ("CANCELED" . "#BF616A")
          ("DELEGATED" . "#81A1C1")   ;; Nordic Blue
          ("REVIEW" . "#88C0D0")      ;; Light Blue
          ("TOREAD" . "#BF616A")
          ("READ" . "#A3BE8C")
          ("TOWATCH" . "#BF616A")
          ("WATCHED" . "#A3BE8C")        ;; Nordic Green
          ("BLOCKED" . "#5E81AC"))
        )   ;; Deep Blue
  (setq org-use-fast-todo-selection t)
  )

;;; Org Tempo
;; Org Structure Template List
;; A list of keys and block types
;; <s[TAB]
(use-package org-tempo
  :ensure nil
  :after org
  :config
  (setq org-structure-template-alist
        '(("s" . "src")
          ("S" . "src sh")
          ("c" . "comment")
          ("C" . "center")
          ("v" . "verse")
          ("l" . "latex")
          ("e" . "src emacs-lisp")
          ("E" . "src emacs-lisp :results value code :lexical t")
          ("t" . "src emacs-lisp :tangle FILENAME")
          ("T" . "src emacs-lisp :tangle FILENAME :mkdirp yes")
          ("x" . "example")
          ("X" . "export")
          ("q" . "quote")))
  ;;Add my own alist
  (tempo-define-template "org-title-block"
                         '("#+title: " (p) n
                           "#+author: Ephrem G." n
                           (concat "#+date: " (format-time-string "%B %-d, %Y")) n %))
  (add-to-list 'org-tempo-tags '("<n" . tempo-template-org-title-block))
  (tempo-define-template "org-title-options-block"
                         '("#+title: " (p) n
                           "#+author: Ephrem G." n
                           (concat "#+date: " (format-time-string "%B %e, %Y")) n
                           n
                           "#+jekyll_tags:" n
                           "#+options: toc:nil date:nil" n %))
  (add-to-list 'org-tempo-tags '("<no" . tempo-template-org-title-options-block))
  (add-to-list 'org-tempo-tags '("<N" . tempo-template-org-title-options-block))
  ;; To fix electric-mode inhibiting tempo
  ;; (add-hook 'org-mode-hook (lambda ()
  ;;                            (setq-local electric-pair-inhibit-predicate
  ;;                                        `(lambda (c)
  ;;                                           (if (char-equal c ?<) t (,electric-pair-inhibit-predicate c))))))

  ;; )
  ;; To fix electric-pair inhibiting tempo's "<" completion
  (defun ef/org-electric-pair-inhibit (char)
    "Never auto-pair `<' in Org; otherwise defer to the default predicate."
    (or (eq char ?<) (electric-pair-default-inhibit char)))
  (add-hook 'org-mode-hook
            (lambda ()
              (setq-local electric-pair-inhibit-predicate #'ef/org-electric-pair-inhibit))))


;;; Pretty Symbol List
(defconst ef/org-prettify-alist
  '(
    ;; SRC CODE
    ("#+BEGIN_SRC" . "»")
    ("#+END_SRC" . "«")
    ("#+begin_src" . "»")
    ("#+end_src" . "«")
    ;; Quote
    ("#+begin_quote" . "")
    ("#+end_quote" . "―")
    ;; Greek Symbols
    ("delta"  . ?Δ)
    ("gamma"  . ?Γ)
    ("phi"    . ?φ)
    ("psi"    . ?ψ)
    ("lambda"  . "λ")
    ;; Arrow
    ("->" . "→")
    ("->>" . "↠")
                                        ; Agenda tags 
    (":@projects:"  . ?☕)
    (":work:"       . ?🚀)
    (":WORK:"       . ?🚀)
    (":@inbox:"     . ?✉)
    (":goal:"       . ?🎯)
    (":task:"       . ?📋)
    (":@thesis:"    . ?📝)
    (":thesis:"     . ?📝)
    (":emacs:"      . ?)
    (":EMACS:"      . ?)
    (":learn:"      . ?🌱)
    (":code:"       . ?💻)
    (":fix:"        . ?🛠)
    (":bug:"        . ?🚩)
    (":read:"       . ?📚)
                                        ; Drawers
    (":properties:" . ?)
    (":PROPERTIES:" . ?)
                                        ; Agenda scheduling
    ("#+STARTUP:" . "")
    ("#+TITLE: " . "")
    ("#+title: " . "")
    ("#+RESULTS:" . "")
    ("#+NAME:" . "")
    ("#+ROAM_TAGS:" . "")
    ("#+FILETAGS:" . "")
    ("#+HTML_HEAD:" . "")
    ("#+SUBTITLE:" . "")
    ("#+AUTHOR:" . "")
    (":Effort:" . "")
    ("SCHEDULED:" . "")
    ("DEADLINE:" . "")
    ) )

  (defun ef/org-apply-prettify ()
    "Install `ef/org-prettify-alist' locally and enable prettify."
    (setq-local prettify-symbols-alist ef/org-prettify-alist)
    (push '("[ ]" . "☐") prettify-symbols-alist)
    (push '("[X]" . "☑") prettify-symbols-alist)
    (push '("[-]" . "❍") prettify-symbols-alist)
    (setq-local prettify-symbols-unprettify-at-point 'right-edge)
    (prettify-symbols-mode 1))
(add-hook 'org-mode-hook #'ef/org-apply-prettify)

;; Strikethrough
(defface org-checkbox-done-text
  '((t (:foreground "#71696A" :strike-through t)))
  "Face for the text part of a checked org-mode checkbox.")

(font-lock-add-keywords
 'org-mode
 `(("^[ \t]*\\(?:[-+*]\\|[0-9]+[).]\\)[ \t]+\\(\\(?:\\[@\\(?:start:\\)?[0-9]+\\][ \t]*\\)?\\[\\(?:X\\|\\([0-9]+\\)/\\2\\)\\][^\n]*\n\\)"
    1 'org-checkbox-done-text prepend))
 'append)



;;; Org-archive
(use-package org-archive
  :ensure nil
  :config
  (setq org-archive-location (concat (expand-file-name "archive/%s_archive::" ef/org-directory)))
  (make-directory (expand-file-name "archive/" ef/org-directory) t)
  :custom
  (org-archive-subtree-save-file-p 'from-org)
  (org-archive-subtree-add-inherited-tags t))


;;; Org Custom Heading Faces
(use-package org
  :ensure nil
  :config
  ;; Org Mode Headings Fonts
  (custom-set-faces
   '(org-level-1 ((t (:inherit outline-1 :height 1.7))))
   '(org-level-2 ((t (:inherit outline-2 :height 1.6))))
   '(org-level-3 ((t (:inherit outline-3 :height 1.5))))
   '(org-level-4 ((t (:inherit outline-4 :height 1.4))))
   '(org-level-5 ((t (:inherit outline-5 :height 1.3))))
   '(org-level-6 ((t (:inherit outline-6 :height 1.2))))
   '(org-level-7 ((t (:inherit outline-7 :height 1.1))))
   '(org-level-8 ((t (:inherit outline-8 :height 1.0))))
   )
  )

;;; Org Attach
;; The dispatcher for attachment commands
(use-package org-attach
  :ensure nil
  :after org
  :custom
  (org-attach-preferred-new-method 'id) ; Necessary to add the ATTACH tag
  (org-attach-auto-tag "ATTACH")       ; See `org-roam-db-node-include-function'
  (org-attach-dir-relative nil)        ; Use relative file paths?
  (org-attach-id-dir (expand-file-name "resources" ef/org-directory))
  (org-attach-method 'cp)            ; Attach copies of files
  (org-attach-archive-delete 'query) ; If subtree is deleted or archived, ask user
  (org-attach-id-to-path-function-list
   '(org-attach-id-ts-folder-format
     org-attach-id-uuid-folder-format
     org-attach-id-fallback-folder-format)))

;;; Org Text Colors and Emphasis
(use-package org
  :ensure nil
  :config
  (setq org-emphasis-alist '(("*" (bold :foreground "#BF616a"))
                             ("/" (italic :foreground "#8aadf4"))
                             ("_" underline)
                             ("+" (:strike-through t))
                             ("=" (:foreground "#a3be8c" :family "Berkeley Nerd Font") verbatim)
                             ("~" (:foreground "#d08770" :family "Berkeley Nerd Font") verbatim)
                             )))

(use-package org
  :ensure nil
  :bind (:map org-mode-map
              ("C-c o e b" . (lambda () (interactive) (org-emphasize ?*)))    ; bold
              ("C-c o e i" . (lambda () (interactive) (org-emphasize ?/)))    ; italic
              ("C-c o e s" . (lambda () (interactive) (org-emphasize ?+)))    ; strike
              ("C-c o e v" . (lambda () (interactive) (org-emphasize ?=)))    ; verbatim
              ("C-c o e c" . (lambda () (interactive) (org-emphasize ?~)))))  ; code


;;; Org SRC Blocks
(use-package org
  :ensure nil
  :config
  (setq org-src-block-faces nil)
  (setq org-inline-src-prettify-results '("⟨" . "⟩"))
  (setq org-src-window-setup 'current-window)
  (setq org-src-fontify-natively t)
  (setq org-src-tab-acts-natively t)
  (setq org-src-preserve-indentation nil)
  (setq org-edit-src-persistent-message nil)
  (setq org-edit-src-turn-on-auto-save nil)
  ;; Fontify highlighting in code blocks in latext
  (setq org-edit-src-auto-save-idle-delay 3)
  (setq org-edit-src-content-indentation 0))

;;; Org Footnote
(use-package org-footnote
  :ensure nil
  :after org
  :custom
  (org-footnote-section nil)
  (org-footnote-auto-adjust t)
  (org-footnote-define-inline nil))

;;; Org Tags
(use-package org
  :ensure nil
  :custom
  (org-tag-alist
   '((:startgroup)
     ("WAITING" . ?w)
     ("HOLD"    . ?h)
     ("REVIEW"  . ?r)
     (:endgroup)
     ("MEETING"  . ?m)
     ("NOTE"     . ?n)
     ("PERSONAL" . ?p)
     ("WORK"     . ?o)        ; was ?W — avoids WAITING collision
     ("EMACS"    . ?e)
     ("CLASS"    . ?c)
     ("IDEA"     . ?i)
     ("LINUX"    . ?l)
     ("FLAGGED"  . ?!)         ; was ?? — avoids help ambiguity
     ("TOC"      . ?T)))       ; used by toc-org
  (org-tag-persistent-alist
   '(("WAITING" . ?w)
     ("HOLD"    . ?h)
     ("REVIEW"  . ?r)))
  (org-auto-align-tags nil)
  (org-fast-tag-selection-single-key 'expert)
  (org-complete-tags-always-offer-all-agenda-tags t)
  ;; delete org-tags-column — dead code with auto-align off
  )

;;; ORG-ID
(use-package org-id
  :ensure nil
  :after org
  :custom
  (org-clone-delete-id t)
  (org-id-method 'ts))


;;; Org Links
(use-package org
  :ensure nil
  :config
  (setq org-link-abbrev-alist
        '(("github"      . "https://github.com/%s")
          ("youtube"     . "https://youtube.com/watch?v=%s")
          ("google"      . "https://google.com/search?q=%s")
          ("wikipedia"   . "https://en.wikipedia.org/wiki/%s")))

  (setq org-link-context-for-files t)
  (setq org-link-keep-stored-after-insertion nil)
  (setq org-id-link-to-org-use-id 'create-if-interactive-and-no-custom-id))


;;; Org-babel
(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((emacs-lisp . t)
     (python . t)
     (shell . t)
     ;; (mermaid . t)
     (org . t)
     (plantuml . t)
     (latex . t)
     (js . t)
     ))
  (setq org-babel-default-header-args
        '((:session . "none")
          (:results . "replace")
          (:exports . "code")
          (:cache . "no")
          (:noweb . "no")
          (:hlines . "no")
          (:tangle . "no")
          (:comments . "link")))
  (setq org-confirm-babel-evaluate t)
  )
;;; FIXME: Better Org-Return
;;;; Option 1
;; (use-package org
;;   :ensure nil
;;   :bind (:map org-mode-map
;; 			  ("RET" . my/org-return-dwim))
;;   :config
;;
;;   (defun my/org-element-descendant-of (type element)
;; 	"Return non-nil if ELEMENT is a descendant of TYPE.
;; TYPE should be an element type, like `item' or `paragraph'.
;; ELEMENT should be a list like that returned by `org-element-context'."
;; 	;; MAYBE: Use `org-element-lineage'.
;; 	(when-let* ((parent (org-element-property :parent element)))
;; 	  (or (eq type (car parent))
;; 		  (my/org-element-descendant-of type parent))))
;;
;;   (defun my/org-return-dwim (&optional default)
;; 	"A helpful replacement for `org-return'.  With prefix, call `org-return'.
;;
;; On headings, move point to position after entry content.  In
;; lists, insert a new item or end the list, with checkbox if
;; appropriate.  In tables, insert a new row or end the table."
;; 	;; Inspired by John Kitchin:
;; 	;; http://kitchingroup.cheme.cmu.edu/blog/2017/04/09/A-better-return-in-org-mode/
;; 	(interactive "P")
;; 	(if default
;; 		(org-return)
;; 	  (cond
;; 	   ;; Act depending on context around point.
;;
;; 	   ((and (eq 'link (car (org-element-context)))
;; 			 org-return-follows-link)
;; 		;; Link: Open it.
;; 		(org-open-at-point-global))
;;
;; 	   ;; ((or (eq
;; 	   ;;       (get-char-property (min (1+ (point)) (point-max)) 'org-overlay-type)
;; 	   ;;       'org-latex-overlay)
;; 	   ;;      (let ((context (org-element-context)))
;; 	   ;;        (and (memq (org-element-type context)
;; 	   ;;                   '(latex-fragment latex-environment))
;; 	   ;;             (eq (point)
;; 	   ;;                 (save-excursion
;; 	   ;;                   (goto-char (org-element-property :end context))
;; 	   ;;                   (skip-chars-backward "\n\r\t ")
;; 	   ;;                   (point))))))
;; 	   ;;  (org-latex-preview))
;;
;; 	   ((org-at-heading-p)
;; 		;; Heading: Move to position after entry content.
;; 		;; NOTE: This is probably the most interesting feature of this function.
;; 		(let ((heading-start (org-entry-beginning-position)))
;; 		  (goto-char (org-entry-end-position))
;; 		  (cond ((and (org-at-heading-p)
;; 					  (= heading-start (org-entry-beginning-position)))
;; 				 ;; Entry ends on its heading; add newline after
;; 				 (end-of-line)
;; 				 (insert "\n\n"))
;; 				(t
;; 				 ;; Entry ends after its heading; back up
;; 				 (forward-line -1)
;; 				 (end-of-line)
;; 				 (when (org-at-heading-p)
;; 				   ;; At the same heading
;; 				   (forward-line)
;; 				   (insert "\n")
;; 				   (forward-line -1))
;; 				 ;; FIXME: looking-back is supposed to be called with more arguments.
;; 				 (while (not (looking-back (rx (repeat 3 (seq (optional blank) "\n")))))
;; 				   (insert "\n"))
;; 				 (forward-line -1)))))
;;
;; 	   ((org-in-item-p)
;; 		;; Plain list.  Yes, this gets a little complicated...
;; 		(let ((context (org-element-context)))
;; 		  (if (or (eq 'plain-list (car context))  ; First item in list
;; 				  (and (eq 'item (car context))
;; 					   (not (eq (org-element-property :contents-begin context)
;; 								(org-element-property :contents-end context))))
;; 				  (my/org-element-descendant-of 'item context))  ; Element in list item, e.g. a link
;; 			  ;; Non-empty item: Add new item.
;; 			  (if (org-at-item-checkbox-p)
;; 				  (org-insert-todo-heading nil)
;; 				(org-insert-item))
;; 			;; Empty item: Close the list.
;; 			;; TODO: Do this with org functions rather than operating on the
;; 			;; text. Can't seem to find the right function.
;; 			(delete-region (line-beginning-position) (line-end-position))
;; 			(insert "\n"))))
;;
;; 	   ((when (fboundp 'org-inlinetask-in-task-p)
;; 		  (org-inlinetask-in-task-p))
;; 		;; Inline task: Don't insert a new heading.
;; 		(org-return))
;;
;; 	   ((org-at-table-p)
;; 		(cond ((save-excursion
;; 				 (beginning-of-line)
;; 				 ;; See `org-table-next-field'.
;; 				 (cl-loop with end = (line-end-position)
;; 						  for cell = (org-element-table-cell-parser)
;; 						  always (equal (org-element-property :contents-begin cell)
;; 										(org-element-property :contents-end cell))
;; 						  while (re-search-forward "|" end t)))
;; 			   ;; Empty row: end the table.
;; 			   (delete-region (line-beginning-position) (line-end-position))
;; 			   (org-return))
;; 			  (t
;; 			   ;; Non-empty row: call `org-return'.
;; 			   (org-return))))
;; 	   (t
;; 		;; All other cases: call `org-return'.
;; 		(org-return))))))



;;; TODO Org-Refile
;; (defconst my-org-todos "~/Org/Capture/")



;;; Strikethrough DONE headlines
(use-package org
  :ensure nil
  :config
  (setq org-fontify-done-headline t)
  (custom-set-faces
   '(org-done ((t (:foreground "PaleGreen"
                               :weight normal
                               :strike-through t))))
   '(org-headline-done
     ((((class color) (min-colors 16) (background dark))
       (:foreground "LightSalmon" :strike-through t))
      (((class color) (min-colors 16) (background light))
       (:foreground "RosyBrown" :strike-through t))))))




;; Remove hooks
;; For better tables
;; (remove-hook 'text-mode-hook #'visual-line-mode)
(add-hook 'text-mode-hook #'auto-fill-mode)





;;; Beautify Org Mode (Word)
(defun my/org-word-processor ()
  "Configure `org-mode' fonts and faces."
  (interactive)
  (when window-system
    ;; First step is to make all Org header levels to use the variable
    ;; font, and be the same color as the default text:
    (let ((default-color (face-attribute 'default :foreground)))
      (dolist (face '(org-level-1 org-level-2 org-level-3 org-level-4
                                  org-level-5 org-level-6 org-level-7 org-level-8))
        (set-face-attribute face nil :height 1.1
                            :foreground default-color :weight 'bold
                            :font "Berkeley Nerd Font")))

    ;; Change the header sizes to show their level visually:
    (set-face-attribute 'org-level-1 nil :height 2.2)
    (set-face-attribute 'org-level-2 nil :height 1.8)
    (set-face-attribute 'org-level-3 nil :height 1.4)
    (set-face-attribute 'org-level-4 nil :height 1.2)

    (dolist (face '(org-block org-code org-verbatim org-table org-drawer
                              org-table org-formula org-special-keyword org-block
                              org-property-value org-document-info-keyword))
      (set-face-attribute face nil :inherit 'fixed-pitch :height 'unspecified))

    (set-face-attribute 'org-block-begin-line nil :height 0.85)
    (set-face-attribute 'org-block-end-line nil :height 0.8)

    (set-face-attribute 'org-drawer nil :height 0.8)
    (set-face-attribute 'org-property-value nil :height 0.85)
    (set-face-attribute 'org-special-keyword nil :height 0.85)))

;;; Flyspell
;; Enable on-the-fly spell checking.
;; (add-hook 'org-mode-hook
;; 		  (lambda ()
;; 			(let ((buffer-name (buffer-name)))
;; 			  (if (or (eq (aref buffer-name 0) ?\s) ; Buffer starting with " *".
;; 					  (and (boundp 'org-babel-exp-reference-buffer)
;; 						   org-babel-exp-reference-buffer)) ; Export buffer.
;; 				  (message "[DON'T TURN ON Flyspell mode in `%s']" buffer-name)
;; 				(message "[Turning on Flyspell mode in `%s']" buffer-name)
;; 				(flyspell-mode)))))


;;; Center Org Buffers
(use-package visual-fill-column
  :ensure t
  :defer t)
(defun my/org-mode-visual-fill ()
  "Center Org buffers in a 100-column text area (no-op if the package is missing)."
  (when (require 'visual-fill-column nil t)
    (setq-local visual-fill-column-width 100
                visual-fill-column-center-text t)
    (visual-fill-column-mode 1)))
(add-hook 'org-mode-hook #'my/org-mode-visual-fill)


;;; Org Timestamps
(use-package org
  :ensure nil
  :config
  (setq org-time-stamp-formats
        '("%Y-%m-%d %a" . "%Y-%m-%d %a %H:%M"))
  (setq org-display-custom-times t)
  ;; Custom formats MUST keep the surrounding <> -- Org strips the first and
  ;; last character to build the [inactive] variant.
  (setq org-time-stamp-custom-formats
        '("<%a, %b %-d>" . "<%a, %b %-d (%-H:%M)>")))


;;;;;;;;;;;;;;;;;;;;
;; ;;; Org Export ;;
;;;;;;;;;;;;;;;;;;;;
;;; Org OX
(use-package ox
  :ensure nil
  :after org
  :init
  (setq org-export-backends '(html latex odt icalendar texinfo md ascii))
  :config
  (setq org-export-with-broken-links t)
  (setq org-export-default-language "en")
  (setq org-export-coding-system 'utf-8)
  (setq org-export-with-tags t)
  (setq org-export-with-smart-quotes t)
  (setq org-export-with-sub-superscripts '{})
  (setq org-export-async-debug t)
  (setq org-export-with-section-numbers nil)
  ;; (setq org-time-stamp-formats
  ;;       '("%Y-%m-%d %a" . "%Y-%m-%d %a %H:%M"))
  ;; (setq org-display-custom-times t)
  ;; (setq org-time-stamp-custom-formats
  ;;       '("%a, %b %-d" . "%a, %b %-d (%-H:%M%p)"))
  ;; (setq org-image-actual-width 700)
  (setq org-export-in-background nil)

  (setq org-export-with-toc t)
  (setopt org-export-with-priority t)
  (setopt org-export-dispatch-use-expert-ui t)
  (setopt org-export-use-babel t)
  (setq org-export-headline-levels 8)
  )

;;; Export to html
(use-package org
  :ensure nil
  :config
  ;; Other options css, inline css
  (setq org-html-htmlize-output-type 'css)
  (setq org-html-head-include-default-style nil)
  (setq org-html-head-include-scripts nil)
  )

;; ;;;; HTML Export for Org
;; ;; For this to work set `org-html-htmlize-output-type' to css
;; (use-package htmlize
;;   :ensure t
;;   :commands (htmlize-buffer
;;              htmlize-file
;;              htmlize-many-files
;;              htmlize-many-files-dired
;;              htmlize-region))

;; (with-eval-after-load 'org
;;   (define-key org-mode-map (kbd "C-<tab>") 'yas-expand)
;;   )

(when (fboundp 'yas-expand)
  (define-key org-mode-map (kbd "C-<tab>") #'yas-expand)))
;;; Global Org keys (agenda and capture are bound in their own files)
(keymap-global-set "C-c o s" #'org-store-link)


(provide 'ef-org)
;;; ef-org.el ends here
