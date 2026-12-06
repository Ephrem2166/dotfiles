;;; init.el ---  -*- lexical-binding: t; no-byte-compile: t; -*-
;;; Commentary:
;;; Code:


(dolist (paths (list (expand-file-name "modules" user-emacs-directory)))
  (add-to-list 'load-path paths))

;; Load a module, but keep going (and say so) if one of them is broken.
;; `condition-case-unless-debug' keeps `--debug-init' working.
(defun ef/require (feature)
  "Require FEATURE; on failure warn and continue with the next module."
  (condition-case-unless-debug err
      (require feature)
    (error
     (display-warning 'ef-init
                      (format "Failed to load `%s': %s" feature (error-message-string err))
                      :error)
     nil)))


;; Move customization settings out of init.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file t))

;;(load-theme 'nano-theme-set-dark)
(require 'elpaca-module)
(setq elpaca-after-init-time (or elpaca-after-init-time (current-time)))
(elpaca-wait)

;; Alternative to elpaca: Builtin
;; (ef/require 'ef-package)

(ef/require 'ef-core)
(ef/require 'ef-themes)
(ef/require 'ef-icons)
(ef/require 'ef-fonts)
(ef/require 'ef-evil)

(ef/require 'ef-keybindings)
(ef/require 'ef-functions)
(ef/require 'ef-modeline)
(ef/require 'ef-appearance)

(ef/require 'ef-completion)
(ef/require 'ef-minibuffer)
(ef/require 'ef-yasnippet)

(ef/require 'ef-dired)
(ef/require 'ef-shell)
(ef/require 'ef-vcs)
(ef/require 'ef-utilities)

(ef/require 'ef-development)
(ef/require 'ef-languages)
(ef/require 'ef-writing)
(ef/require 'ef-reading)
(ef/require 'ef-org)
(ef/require 'ef-org-agenda)
(ef/require 'ef-org-capture)
(ef/require 'ef-org-external)
;; External
(ef/require 'ef-programming)
;; (ef/require 'ef-comm)
(ef/require 'ef-experiment)
;; (ef/require 'ef-general)
;; (ef/require 'ef-company)
;; (ef/require 'ef-lsp)
