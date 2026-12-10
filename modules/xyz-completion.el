;;; xyz-completion.el --- 补全与导航设置 -*- lexical-binding: t; -*-
(setq enable-recursive-minibuffers t)

(setq completion-ignore-case t
      read-buffer-completion-ignore-case t
      read-file-name-completion-ignore-case t)

(use-package vertico
  :custom
  (vertico-count 15)
  (vertico-cycle t)
  :hook (rfn-eshadow-update-overlay . vertico-directory-tidy)
  :init
  (vertico-mode))

(use-package orderless
  :init
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles basic partial-completion)))))

(use-package consult
  :init
  (setq register-preview-delay 0.5
        register-preview-function #'consult-register-window)
  ;; Use Consult to select xref locations with preview
  (with-eval-after-load 'xref
    (setq xref-show-xrefs-function #'consult-xref
          xref-show-definitions-function #'consult-xref))
  :config
  (setq consult-narrow-key "<"))

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.1)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-popupinfo-mode '(0.4, 0.2))
  :hook ((after-init . global-corfu-mode)
         (global-corfu-mode . corfu-popupinfo-mode)
         (global-corfu-mode . corfu-history-mode))
  :config
  (add-hook 'before-save-hook #'corfu-quit))

(setq tab-always-indent 'complete)
(setq read-extended-command-predicate #'command-completion-default-include-p)

(use-package nerd-icons-corfu
  :after corfu
  :init
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package marginalia
  :init
  (marginalia-mode))

(use-package embark
  :config
  (setq prefix-help-command #'embark-prefix-help-command))

(use-package embark-consult)

(use-package yasnippet
  :config
  (yas-global-mode 1))

(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-elisp-block))

(provide 'xyz-completion)
;;; xyz-completion.el ends here
