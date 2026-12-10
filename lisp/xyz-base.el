;;; xyz-base.el --- 基础界面与行为设置 -*- lexical-binding: t; -*-

;; 关闭菜单栏、工具栏、滚动条
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; 关闭默认的响铃声
(setq ring-bell-function 'ignore)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))

;; 关闭自动保存和备份
(setq auto-save-default nil)
(setq make-backup-files nil)

(setq use-dialog-box nil)
(setq-default indent-tabs-mode nil)

(provide 'xyz-base)
;;; xyz-base.el ends here
