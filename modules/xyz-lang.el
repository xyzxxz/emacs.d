;;; xyz-lang.el --- 语言与 LSP 设置 -*- lexical-binding: t; -*-

(use-package eglot
  :straight (:type built-in)
  :hook (prog-mode . eglot-ensure))

(use-package flymake
  :straight (:type built-in)
  :hook (prog-mode . flymake-mode))

(use-package cc-mode
  :straight (:type built-in)
  :init
  (setq-default c-basic-offset 4))

(use-package cmake-ts-mode
  :straight (:type built-in)
  :mode (("CMakeLists\\.txt\\'" . cmake-ts-mode)
         ("\\.cmake\\'" . cmake-ts-mode)))

(provide 'xyz-lang)
;;; xyz-lang.el ends here
