;;; xyz-edit.el --- 编辑增强 -*- lexical-binding: t; -*-

(electric-pair-mode 1)
(delete-selection-mode 1)
(global-auto-revert-mode 1)

(use-package avy
  :straight `(avy
              :type nil
              :local-repo ,(expand-file-name "avy" xyz-local-dir))
  :hook (after-init . avy-setup-default)
  :config
  (setq avy-all-windows nil
        avy-all-windows-alt t
        avy-background t
        avy-style 'pre))

(use-package rg)

(use-package rainbow-delimiters
  :straight `(rainbow-delimiters
              :type nil
              :local-repo ,(expand-file-name "rainbow-delimiters" xyz-local-dir))
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package ace-window
  :straight `(ace-window
              :type nil
              :local-repo ,(expand-file-name "ace-window" xyz-local-dir))
  :bind ("M-o" . ace-window))

(use-package ace-link
  :straight `(ace-link
              :type nil
              :local-repo ,(expand-file-name "ace-link" xyz-local-dir))
  :config
  (ace-link-setup-default))

(use-package colorful-mode
  :config
  (global-colorful-mode 1))

(use-package paren
  :straight (:type built-in)
  :hook (after-init . show-paren-mode))

(use-package pulsar
  :config
  (pulsar-global-mode 1))

(use-package olivetti
  :hook (text-mode . olivetti-mode))

(provide 'xyz-edit)
;;; xyz-edit.el ends here
