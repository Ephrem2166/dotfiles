;;; ef-org-agenda.el ---  -*- lexical-binding: t; -*-

;;; Commentary:
;;

;;; Code:
;;; Variables
(defconst ef/agenda-files
  (list (expand-file-name "capture/appt.org"    ef/org-directory)
        (expand-file-name "capture/links.org"   ef/org-directory)
        (expand-file-name "capture/today.org"   ef/org-directory)
        (expand-file-name "capture/tasks.org"   ef/org-directory)
        (expand-file-name "capture/notes.org"   ef/org-directory)
        (expand-file-name "capture/journal.org" ef/org-directory)))
;; Make sure every agenda file exists so `org-agenda' never prompts about
;; "non-existent agenda file" before the first capture.
(dolist (f ef/agenda-files)
  (unless (file-exists-p f)
    (make-directory (file-name-directory f) t)
    (write-region "" nil f nil 'silent)))

;;; Org Agenda
(use-package org-agenda
  :ensure nil
  :bind ("C-c o a" . org-agenda)
  :custom
  (org-agenda-files ef/agenda-files)
  (org-deadline-warning-days 3)
  (org-agenda-inhibit-startup t)
  ;; (setopt org-agenda-files (list org-directory))

  ;; (setopt org-agenda-files (list my-org-todos))
  ;; (setopt org-agenda-files '(
  ;; "~/Documents/Notes/Org Notes/Agenda/tasks.org"
  ;; "~/Documents/Notes/Org Notes/Agenda/links.org"
  ;; "~/Documents/Notes/Org Notes/Agenda/codes.org"
  ;; "~/Documents/Notes/Org Notes/Agenda/journal.org"
  ;; "~/Documents/Notes/Org Notes/Agenda/notes.org"
  ;; ))
  (org-agenda-remove-tags t)
  (org-agenda-restore-windows-after-quit t)
  (org-agenda-skip-deadline-if-done t)
  (org-agenda-skip-scheduled-if-done t)
  (org-agenda-skip-timestamp-if-done t)
  (org-agenda-sorting-strategy
   '((agenda time-up deadline-up scheduled-up todo-state-up priority-down)
     (todo todo-state-up priority-down deadline-up)
     (tags todo-state-up priority-down deadline-up)
     (search todo-state-up priority-down deadline-up)))
  (org-agenda-tags-todo-honor-ignore-options t)
  ;; (setopt org-agenda-use-tag-inheritance nil)
  (org-agenda-window-frame-fractions '(0.0 . 0.5))
  ;; From protesilaos
  (org-agenda-span 'week)
  (org-agenda-start-on-weekday 1)
  (org-agenda-confirm-kill t)
  (org-agenda-show-all-dates t)
  (org-agenda-show-outline-path nil)
  (org-agenda-window-setup 'current-window)
  (org-agenda-skip-comment-trees t)
  (org-agenda-menu-show-matcher t)
  (org-agenda-menu-two-columns nil)
  (org-agenda-sticky nil)
  (org-agenda-custom-commands-contexts nil)
  (org-agenda-max-entries nil)
  (org-agenda-max-todos nil)
  (org-agenda-max-tags nil)
  (org-agenda-max-effort nil)
  (org-agenda-prefix-format
   '((agenda . " %i %-12:c%?-12t%s")
     (todo . " %i %-12:c")
     (tags . " %i %-12:c")
     (search . " %i %-12:c")))
  (org-agenda-breadcrumbs-separator "->")
  (org-agenda-todo-keyword-format "%-1s")
  (org-agenda-fontify-priorities 'cookies)
  (org-agenda-category-icon-alist nil)
  (org-agenda-remove-times-when-in-prefix nil)
  (org-agenda-remove-timeranges-from-blocks nil)
  (org-agenda-compact-blocks nil)
  (org-agenda-block-separator ?-)
  ;; Agenda marks
  (org-agenda-bulk-mark-char "#")
  (org-agenda-persistent-marks nil)

  ;; Agenda follow mode
  (org-agenda-start-with-follow-mode nil)
  (org-agenda-follow-indirect t)

  ;; Deadline and Schedule Timestamps
  (org-agenda-include-deadlines t)
  (org-agenda-skip-scheduled-if-deadline-is-shown 'not-today)
  (org-agenda-skip-timestamp-if-deadline-is-shown t)
  (org-agenda-skip-deadline-prewarning-if-scheduled 1)
  (org-agenda-skip-scheduled-delay-if-deadline nil)
  (org-agenda-skip-additional-timestamps-same-entry nil)
  (org-agenda-search-headline-for-time nil)
  (org-scheduled-past-days 30)
  (org-deadline-past-days 30)
  (org-agenda-move-date-from-past-immediately-to-today t)
  (org-agenda-show-future-repeats t)
  (org-agenda-prefer-last-repeat nil)
  (org-agenda-timerange-leaders
   '("" "(%d/%d): "))
  (org-agenda-scheduled-leaders
   '("Scheduled: " "Sched.%2dx: "))
  (org-agenda-inactive-leader "[")
  (org-agenda-deadline-leaders
   '("Deadline:  " "In %3d d.: " "%2d d. ago: "))

  ;; Time Grid
  (org-agenda-time-leading-zero t)
  (org-agenda-timegrid-use-ampm nil)
  (org-agenda-use-time-grid t)
  (org-agenda-show-current-time-in-grid t)
  ;; (setopt org-agenda-current-time-string (concat "Now " (make-string 70 ?.)))
  (org-agenda-time-grid
   '((daily today require-timed)
     ( 0500 0600 0700 0800 0900 1000
       1100 1200 1300 1400 1500 1600
       1700 1800 1900 2000 2100 2200)
     "" ""))
  (org-agenda-default-appointment-duration nil)

  ;; Agenda global to-do list
  (org-agenda-todo-ignore-with-date t)
  ;; (setopt org-agenda-todo-ignore-timestamp t)
  (org-agenda-todo-ignore-scheduled t)
  (org-agenda-todo-ignore-deadlines t)
  (org-agenda-todo-ignore-time-comparison-use-seconds t)

  ;; Agenda Tagged Items
  (org-agenda-show-inherited-tags t)
  (org-agenda-use-tag-inheritance
   '(todo search agenda))
  (org-agenda-hide-tags-regexp nil)
  (org-agenda-tags-column 0)

  )


;;; Agenda files (set eagerly: refile targets and %^g tag completion use it)
(use-package org
  :ensure nil
  :config
  (setq org-agenda-files ef/agenda-files)
  (setq org-agenda-skip-unavailable-files t))

;;; Org Log
(use-package org
  :ensure nil
  :config
  (setopt org-log-done 'time)
  (setopt org-log-into-drawer t)
  (setopt org-log-note-clock-out nil)
  (setopt org-log-redeadline 'time)
  (setopt org-log-reschedule 'time)
  )


;;; Org Agenda Custom Commands
(use-package org
  :ensure nil
  :config
  (setq org-agenda-custom-commands
        '(
          ;; Daily dashboard
          ("d" "Daily dashboard"
           ((agenda "" ((org-agenda-span 'day)))
            (todo "IN-PROGRESS" ((org-agenda-overriding-header "In progress")))
            (todo "TODO" ((org-agenda-overriding-header "Unscheduled tasks")
                          (org-agenda-todo-ignore-scheduled 'all)))))

          ;; Remove
          ("#" " To remove (Use C-k)"
           ((todo "DONE|CANCELED"))
           ((org-agenda-overriding-header "Items to remove")
            ))
          ;; Next Week Scheduled
          ("H" " Next week scheduled/deadline"
           agenda ""
           ((org-agenda-overriding-header "Next week")
            (org-agenda-entry-types '(:deadline :scheduled))
            (org-agenda-span 'week)
            (org-agenda-start-day "+1w")
            (org-agenda-start-on-weekday nil)
            (org-deadline-warning-days 1)
            ))

          ) ))

;;; Org Clock
(use-package org-clock
  :ensure nil
  :after org
  :custom
  (org-clock-clocked-in-display nil)
  (org-clock-idle-time 10)
  (org-clock-in-resume t)
  (org-clock-in-switch-to-state "IN-PROGRESS")
  (org-clock-out-switch-to-state nil)
  (org-clock-into-drawer "LOGBOOK")
  (org-clock-mode-line-total 'current)
  (org-clock-out-remove-zero-time-clocks t)
  (org-clock-resolve-expert t)
  (org-clock-persist t)
  (org-clock-persist-query-resume nil)
  ;; (org-clock-persist-file (user-data "org-clock-save.el"))
  :config
  ;; `org-clock-persist` has no effect without this
  (org-clock-persistence-insinuate)
  )


(provide 'ef-org-agenda)
;;; ef-org-agenda.el ends here
