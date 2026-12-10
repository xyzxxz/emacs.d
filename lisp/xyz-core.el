;;; xyz-core.el --- 核心设置 -*- lexical-binding: t; -*-

;;; Commentary:
;; 启动性能等核心配置。

;;; Code:

(use-package gcmh
  :straight `(gcmh
              :type nil
              :local-repo ,(expand-file-name "gcmh" xyz-local-dir))
  :demand t
  :custom
  (gcmh-high-cons-threshold (* 100 1024 1024))
  :config
  (gcmh-mode 1))

(provide 'xyz-core)
;;; xyz-core.el ends here
