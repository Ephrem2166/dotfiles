;;; ef-org-external.el ---  -*- lexical-binding: t; -*-

;;; Commentary:
;;

;;; Code:


;;; Org Appear
;; Shows emphasis markers when the cursor is on the emphasized region
(use-package org-appear
  :ensure t
  :after org
  :hook (org-mode . org-appear-mode)
  :config
  (setq org-appear-autoemphasis   t
        ;; org-hide-emphasis-markers t
        org-appear-autolinks      'just-brackets
        org-appear-autoentities   t
        org-appear-autosubmarkers t
        org-appear-delay 0.0
        org-appear-autokeywords t
        org-appear-inside-latex t
        org-appear-trigger 'always
        )
  ;; (run-at-time nil nil #'org-appear--set-elements)

  )


;;; Org Auto Tangle
;; Automatically and Asynchronously tangles org files on save
(use-package org-auto-tangle
  :ensure t
  :after org
  :defer t
  :hook (org-mode . org-auto-tangle-mode)
  :config
  ;; Set it to t if you want it to autotangle
  (setq org-auto-tangle-default nil))



;;; ORG-CLIPLINK
;; Insert org-mode links from the clipboard
(use-package org-cliplink
  :ensure t
  :after org
  :bind (:map org-mode-map ("C-c o p" . org-cliplink))
  )



;;; Org Download
;; Image drag-and-drop for org-mode
(use-package org-download
  :ensure t
  :after (org org-attach)
  ;; :ensure-system-package (scrot)
  :hook (org-mode . org-download-enable)
  :custom
  ;; (org-image-actual-width 400)
  (org-download-method 'attach)
  (org-download-screenshot-method "scrot -s %s") ; Use scrot
  ;; (org-download-image-dir (progn (require 'org-attach) org-attach-id-dir))
  (org-attach-id-dir (expand-file-name "attachments/" ef/org-directory))
  ;; (org-download-image-dir (expand-file-name "resources" ef/org-directory))
  (org-download-heading-lvl nil)
  (org-download-timestamp "%Y-%m-%d_%H-%M-%S_") ; Default
  (org-download-image-html-width 700))


;;; Org Modern Indent
;; Instead of org outline mode
(use-package org-modern-indent
  :ensure (:host github :repo "jdtsmith/org-modern-indent")
  :after org
  ;; :hook (org-indent-mode . org-modern-indent-mode)
  ;; NOTE: add-hook default = prepend; use (add-hook 'org-mode-hook
  ;; #'org-modern-indent-mode 95) if you need it to run late in the hook.
  :init
  (add-hook 'org-mode-hook #'org-modern-indent-mode 90)
  )



;;; ORG JOURNAL
(use-package org-journal
  :ensure t
  :after org
  :config
  ;; `org-journal-dir' must be set before the package loads
  :init
  (setq org-journal-dir (expand-file-name "journal/" org-directory))
  ;;(setq org-journal-dir (expand-file-name (concat org-directory "my_journal/")))
  (setq org-journal-file-type 'weekly)
  (setq org-journal-file-format "%Y-%m-%d.org")
  (setq org-journal-date-format "%A, %Y-%m-%d")
  )



;;; Mermaid
;; Org-babel support for mermaid evaluation
(use-package ob-mermaid
  :ensure t
  ;; :defer t
  :after org
  :config
  ;; (ob-mermaid-cli-path (expand-file-name "~/.npm/bin/mmdc"))
  (setq ob-mermaid-cli-path (or (executable-find "mmdc")
                                (expand-file-name "~/.npm/bin/mmdc")))
  (add-to-list 'org-babel-load-languages '(mermaid . t))
  (org-babel-do-load-languages 'org-babel-load-languages
                               org-babel-load-languages))


;;; Org Modern
;; Modern Look for Org
(use-package org-modern
  :ensure t
  :after org
  :preface
  (defun ef/org-modern-spacing ()
    (setq-local line-spacing (if (bound-and-true-p org-modern-mode) 0.4 0.0))
    )

  ;; :config
  ;; (global-org-modern-mode)
  :hook
  ((org-mode . org-modern-mode)
   (org-agenda-finalize . org-modern-agenda)
   ;; (org-mode . ef/org-modern-spacing)
   ;; run after the mode is toggled so `org-modern-mode' is already set
   (org-modern-mode . ef/org-modern-spacing)
   )
  :custom
  ;; (org-catch-invisible-edits 'show-and-error)
  (org-modern-block-fringe nil)
  ;; Needed for org-modern-indent
  (org-modern-hide-stars nil)
  ;; Todo
  (org-modern-todo t)
  (org-modern-todo-faces
   '(("NEXT" :inherit (bold success org-modern-todo))
     ("TODO" :inherit (org-todo org-modern-todo))
     ("HOLD" :inherit (shadow error org-modern-todo))
     ("MAYBE" :inherit (shadow org-todo org-modern-todo))
     ("DONE" :inherit (bold org-done org-modern-todo))
     ("CANCELED" :inherit (error org-modern-todo))))
  (org-modern-horizontal-rule (make-string 36 ?─))
  ;; Label
  (org-modern-label-border 1)
  ;; (org-modern-label  ((t :height 0.9 :width condensed :weight regular :underline nil)))
  ;; Footnote
  (org-modern-footnote '(nil (raise 0.15) (height 0.9)))
  ;; Tag
  (org-modern-tag t)
  (org-modern-tag-faces
   '(("project" :inverse-video t)   ))
  ;;  `(("project"
  ;;     :foreground ,(face-background 'default nil t)
  ;;     :background ,(face-foreground 'default nil t))))
  ;; ;; Priority
  (org-modern-priority t)
  (org-modern-priority-faces
   '((?A :inverse-video t :inherit (bold org-priority))
     (?B :inverse-video t :inherit (bold org-priority))
     (?C :inverse-video t :inherit org-priority)
     (?D :inverse-video t :inherit org-priority)
     (?E :inverse-video t :inherit (shadow org-priority))
     (?F :inverse-video t :inherit (shadow org-priority))))
  ;; Table
  (org-modern-table t)
  (org-modern-table-vertical nil)
  (org-modern-table-horizontal nil)
  ;;(org-modern-horizontal-rule t)
  ;; List
  (org-modern-list '((?+ . "+")
                     (?- . "-")
                     (?* . "•")))
  ;; Org Modern Star Options
  ;; org-modern >= 1.0: `org-modern-star' is nil/`fold'/`replace'; the glyphs
  ;; live in `org-modern-replace-stars'.
  (org-modern-star 'replace)
  (org-modern-replace-stars '("✖" "✚" "◉" "○" "✸" "✿" "✤" "✜" "◆" "▶"))
  ;; (org-modern-star '("✖" "✚" "◉" "○" "✸" "✿" "✤" "✜" "◆" "▶"))
  ;; (org-modern-star ["◉" "○" "✸" "✳" "◈" "◇" "✿" "❀" "✜"])
  ;; (org-modern-star ["◉" "·○" "··◈" "···◇" "····✳"]) ; OK.
  ;; (org-modern-star ["◈" "·◈" "··◇" "···◇" "·····"]) ; OK.

  (org-modern-checkbox
   '((?X . " ")
     (?- . "▣")
     (?\s . " ")))

  ;;org-modern-star '("◉" "○" "◎" "▣" "▢" "◈" "◇")
  ;; (org-modern-fold-stars
  ;; '(("▶" . "▼")
  ;;   ("▷" . "▽")
  ;;   ("⯈" . "⯆")
  ;;   ("▹" . "▿")
  ;;   ("▸" . "▾")))

  ;; Block Names Options
  ;;
  ;; (org-modern-block-name
  ;;  '((t . t)
  ;;    ("src" "»" "«")
  ;;    ("example" "»–" "–«")
  ;;    ("quote" "❝" "❞")
  ;;    ("export" "⏩" "⏪")))
  ;; Another Option
  (org-modern-block-name
   '((t . t)
     ("src" "»" "∥")
     ("example" "»–" "∥")
     ("quote" "❝" "❞")))

  ;; Keyword
  ;; (org-modern-keyword "‣ ")
  (org-modern-keyword
   '((t . t)
     ("title" . "𝙏")
     ("subtitle" . "𝙩")
     ("author" . "𝘼")
     ("email" . "")
     ("date" . "𝘿")
     ("property" . "󰠳")
     ("options" . #("󰘵" 0 1 (display (height 0.75))))
     ("startup" . "⏻")
     ("macro" . "𝓜")
     ("bind" . "󰌷")
     ("bibliography" . "")
     ("print_bibliography" . "󰌱")
     ("cite_export" . "⮭")
     ("print_glossary" . "󰌱ᴬᶻ")
     ("glossary_sources" . "󰒻")
     ("include" . "⇤")
     ("setupfile" . "⇚")
     ("call" . "󰜎")
     ("name" . "⁍")
     ("header" . "›")
     ("caption" . "☰")
     ("results" . "∴")
     ;; ("options" . "  ")
     ;; ("property" . "  ")
     ("reveal" . " 󰐩 ")
     ("logbook" . "  ")
     ("language" . " 󰗊 ")
     ("todo" . "  ")
     ("tags" . "  ")
     ("exclude_tags" . " 󱈣 ")
     ("latex" . "  ")
     ("latex_compiler" . "  ")
     ("latex_class" . "  ")
     ("latex_header" . "  ")
     ("html_head" . "  ")



     )

   )
  ;; Miscellaneous
  (org-modern-timestamp t)
  :init
  (modify-all-frames-parameters
   '((right-divider-width . 2)
     (internal-border-width . 0)))

  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ;;; Better Org Modern ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;
(use-package org
  :ensure nil
  :config
  ;;; Better Org Modern
  (defun my/org-modern-hook ()
    "Enabling org-modern and changing all sorts of settings according to its README."
    (interactive)

    ;; Option 1: Per buffer
    (add-hook 'org-mode-hook #'org-modern-mode)
    (add-hook 'org-agenda-finalize-hook #'org-modern-agenda)

    ;; Option 2: Globally
    ;; (global-org-modern-mode)

    ;; Minimal UI
    (package-initialize)
    (menu-bar-mode -1)
    (tool-bar-mode -1)
    (scroll-bar-mode -1)
                                        ;  (modus-themes-load-operandi)

    ;; Choose some fonts
    (set-face-attribute 'default nil :family "Berkeley Nerd Font")
    (set-face-attribute 'variable-pitch nil :family "SN Pro")
    (set-face-attribute 'org-modern-symbol nil :family "Berkeley Nerd Font")

    ;; Add frame borders and window dividers
    (modify-all-frames-parameters
     '((right-divider-width . 40)
       (internal-border-width . 40)))
    (dolist (face '(window-divider
                    window-divider-first-pixel
                    window-divider-last-pixel))
      (face-spec-reset-face face)
      (set-face-foreground face (face-attribute 'default :background)))
    (set-face-background 'fringe (face-attribute 'default :background))

    (setq
     ;; Edit settings
     org-auto-align-tags nil
     org-tags-column 0
     org-catch-invisible-edits 'show-and-error
     org-special-ctrl-a/e t
     org-insert-heading-respect-content t

     ;; Org styling, hide markup etc.
     org-hide-emphasis-markers t
     org-pretty-entities t
     org-ellipsis "…"

     ;; Do not add source block fringe markers if org-indent-mode is
     ;; enabled. org-indent-mode uses line prefixes for indentation.
     ;; Therefore we cannot have both.

     ;; Agenda styling
     org-agenda-tags-column 0
     ;; org-agenda-block-separator ?─
     org-agenda-time-grid
     '((daily today require-timed)
       (800 1000 1200 1400 1600 1800 2000)
       " ┄┄┄┄┄ " "┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄")
     org-agenda-current-time-string
     "⭠ now ─────────────────────────────────────────────────")

    ;; (global-org-modern-mode)

    )


  )

;;; Org Noter
;; A synchronized org-mode document annotator
;; Just press i
(use-package org-noter
  :ensure t
  :defer
  :after org
  :custom
  (org-noter-always-create-frame nil)
  (org-noter-notes-search-path (list ef/org-directory))
  (org-noter-kill-frame-at-session-end nil)
  (org-noter-use-indirect-buffer t)
  (org-noter-disable-narrowing nil)
  (org-noter-hide-other t)
  (org-noter-auto-save-last-location nil)
  (org-noter-separate-notes-from-heading t)
  (org-noter-highlight-selected-text t) ; Always leave highlights from annotations
  (org-noter-arrow-foreground-color "red")
  (org-noter-arrow-background-color "black")
  (org-noter-doc-property-in-notes nil)
  (org-noter-insert-note-no-questions nil) ; Activate this setting if I rarely type my own titles
  (org-noter-max-short-selected-text-length 0) ; Always enclose in quote block
  )


;;; TODO: Org-pdftools (ERRORS)
;; Support for links to documents in pdfview mode
;; (use-package org-pdftools
;;   :ensure t
;;   :hook (org-mode . org-pdftools-setup-link))


;;; FIXME: Org Present
(use-package org-present
  :ensure t
  :after org
  :preface
  (defun my/org-present-start (&rest args)
    (display-line-numbers-mode -1)
    (visual-line-mode 1)
    (org-display-inline-images)
    (org-present-hide-cursor)
    (org-present-read-only)
    (org-present-big)
    (setq header-line-format " "))
  (defun my/org-present-end (&rest args)
    ;; (display-line-numbers-mode 1)
    ;; (setq display-line-numbers-type 'visual)
    ;; (visual-line-mode 0)
    (org-remove-inline-images)
    (org-present-show-cursor)
    (org-present-read-write)
    (setq header-line-format nil))
  (defun my/org-present-prepare-slide (buffer-name heading)
    ;; Show only top-level headlines
    (org-cycle-overview)
    ;; Unfold the current entry
    (org-fold-show-entry)
    ;; Show only direct subheadings of the slide but don't expand them
    (org-fold-show-children))
  :hook
  ((org-present-mode . my/org-present-start)
   (org-present-mode-quit . my/org-present-end))
  :custom
  (org-present-after-navigate-functions  '(my/org-present-prepare-slide))
  )



;;; Org Remark
;; Org-remark lets you highlight and annotate text files, websites,
;; EPUB books and Info documentation with using Org mode.
(use-package org-remark
  :ensure t
  :hook (after-init . org-remark-global-tracking-mode)
  :after org
  :bind (;; :bind keyword also implicitly defers org-remark itself.
         ;; Keybindings before :map is set for global-map. Adjust the keybinds
         ;; as you see fit.
         ("C-c o m" . org-remark-mark)
         ("C-c o l" . org-remark-mark-line)
         :map org-remark-mode-map
         ("C-c o o" . org-remark-open)
         ("C-c o ]" . org-remark-view-next)
         ("C-c o [" . org-remark-view-prev)
         ("C-c o r" . org-remark-remove)
         ("C-c o d" . org-remark-delete))
  :custom
  (org-remark-source-file-name 'abbreviate-file-name)
  (org-remark-notes-file-name
   (if (fboundp 'no-littering-expand-var-file-name)
       (no-littering-expand-var-file-name "org-remark/marginalia.org")
     (expand-file-name "org-remark/marginalia.org" user-emacs-directory)))

  (org-remark-notes-display-buffer-action `((display-buffer-in-side-window)
                                            (side . right)
                                            (slot . 1)))
  (org-remark-create-default-pen-set nil)
  (org-remark-notes-auto-delete nil)
  :config
  (with-eval-after-load 'eww
    (org-remark-eww-mode 1))
  (with-eval-after-load 'nov
    (org-remark-nov-mode 1))
  (with-eval-after-load 'info
    (org-remark-info-mode 1))

  (with-eval-after-load 'all-the-icons
    (setopt org-remark-icon-notes (all-the-icons-material "details")
            org-remark-icon-position-adjusted (all-the-icons-material "error")
            org-remark-line-icon (all-the-icons-faicon "sticky-note"))))




;;; Org Superstar
;; Prettify headings and plain lists in org mode
(use-package org-superstar
  :disabled
  :hook (org-mode . org-superstar-mode)
  :init
  (setq org-superstar-headline-bullets-list '("✖" "✚" "◉" "○" "▶")
        ;; org-superstar-special-todo-items t
        org-ellipsis " ↴ ")
  :custom
  (org-hide-leading-stars nil)
  (org-indent-mode-turns-on-hiding-stars nil)
  (org-superstar-remove-leading-stars nil)

  ;; Headlines
  (org-superstar-leading-bullet ?·)
  ;; Todos
  (org-superstar-special-todo-items nil)
  ;; Update when I change `org-todo-keywords'
  (org-superstar-todo-bullet-alist
   '(("NEXT" . ?☐)
     ("TODO" . ?☐)
     ("HOLD" . ?☐)
     ("DONE" . ?☑)
     ("CANCELED" . ?☑)
     ("[ ]"  . ?☐)
     ("[X]"  . ?☑)))

  ;; Plain lists
  (org-superstar-prettify-item-bullets t)
  (org-superstar-first-inlinetask-bullet ?▶)
  (org-superstar-item-bullet-alist
   '((?+ . "◦")                         ; List taken from `org-modern'
     (?- . "–")
     (?* . "‣"))) )

;;; toc-org
;; Add table of contents to org mode files
(use-package toc-org
  :ensure t
  :after org
  :hook (
         (org-mode . toc-org-enable)
         (markdown-mode . toc-org-enable)
         )
  ;; :commands toc-org-enable
  ;; :init
  ;; (add-to-list 'org-tag-alist '("TOC" . ?T))
  :commands toc-org-enable)


;;; Org Make TOC
;; (use-package org-make-toc
;;   :ensure t)


;;; Org-Transclusion
;; Transclude text content via links
;; (use-package org-transclusion
;;   :ensure nil
;;   :after org
;;   :hook
;;   (org-mode . org-transclusion-mode)
;;     :custom
;;   (org-transclusion-include-first-section t)
;;   (org-transclusion-exclude-elements '(property-drawer)))


;;; TODO Org-noter-pdftools



;;; Valign
(use-package valign
  :ensure t
  :hook ((org-mode markdown-mode) . valign-mode)
  :init
  (setq valign-fancy-bar t)
  )

;;;; Ox-ODT
(use-package ox-odt
  :ensure nil
  :defer t
  :config
  (setq org-odt-preferred-output-format "docx"))

;;;; TODO ox-epub
;;;; engrave-faces (required by `org-latex-src-block-backend' = engraved)
(use-package engrave-faces
  :ensure t
  :defer t)

;;;; OX-Latex
(use-package ox-latex
  :ensure nil
  :after org
  :custom
  (org-latex-compiler "lualatex")
  (org-latex-src-block-backend 'engraved)
  (org-latex-pdf-process
   (list "latexmk -shell-escape  -pdf -%latex -interaction=nonstopmode -output-directory=%o %f"))
  ;; (org-export-with-toc t)

  )
;;;; Ox-pandoc
;; Export to whatever file format pandoc can export to
(use-package ox-pandoc
  :ensure t
  :after org
  )



(provide 'ef-org-external)

;;; ef-org-external.el ends here
