;;; xyz-org.el --- Org 配置 -*- lexical-binding: t; -*-

(setq org-directory (expand-file-name "~/org")
      org-agenda-files (list org-directory)
      org-startup-indented t
      org-hide-leading-stars t
      org-adapt-indentation nil
      org-ellipsis " …"
      org-pretty-entities t
      org-return-follows-link t
      org-log-done 'time
      org-catch-invisible-edits 'show-and-error
      org-src-fontify-natively t
      org-src-tab-acts-natively t
      org-src-preserve-indentation t
      org-edit-src-content-indentation 0)

(use-package org
  :straight (:type built-in)
  :custom
  (org-agenda-window-setup 'current-window)
  (org-agenda-span 'week)
  (org-agenda-start-with-log-mode t)
  (org-agenda-skip-scheduled-if-done t)
  (org-agenda-skip-deadline-if-done t)
  (org-capture-templates
   '(("t" "Task" entry
      (file+headline "inbox.org" "Tasks")
      "* TODO %?\n  %U\n")
     ("n" "Note" entry
      (file+headline "notes.org" "Notes")
      "* %?\n  %U\n"))))

(use-package org-modern
  :custom
  (org-modern-star 'replace)
  (org-modern-hide-stars 'leading)
  :config
  (global-org-modern-mode 1))

(use-package org-roam
  :custom
  (org-roam-directory (expand-file-name "roam" org-directory))
  (org-roam-completion-everywhere t)
  :config
  (org-roam-db-autosync-mode))

(provide 'xyz-org)
;;; xyz-org.el ends here
