;;; init.el --- 主初始化 -*- lexical-binding: t; -*-

;; 将 lisp/ 和 modules/ 加入 load-path
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "modules" user-emacs-directory))

(defconst xyz-local-dir (expand-file-name "site-lisp" user-emacs-directory)
  "My custom dir for local packages.")

;; 基础设置
(require 'xyz-base)

;; straight.el 引导安装
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el"
                         user-emacs-directory))
      (bootstrap-version 6))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; git 克隆深度为 1（须在直引导前设置，install.el 会把它传给子进程）
(setq straight-vc-git-default-clone-depth 1)

;; use-package（由 straight.el 管理安装）
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)

(require 'xyz-core)
(require 'xyz-ui)
(require 'xyz-edit)
(require 'xyz-completion)
(require 'xyz-org)
(require 'xyz-lang)
(require 'xyz-keybinding)

;;; init.el ends here
