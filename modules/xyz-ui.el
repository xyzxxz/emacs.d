;;; xyz-ui.el --- 主题与模型行设置 -*- lexical-binding: t; -*-

;; 关闭默认启动界面
(setq inhibit-startup-screen t)

(use-package dracula-theme
  :config
  (load-theme 'dracula t))

(use-package nerd-icons)

(use-package doom-modeline
  :hook (after-init . doom-modeline-mode))

(use-package dashboard
  :init
  (setq dashboard-center-content t
        dashboard-vertically-center-content t)
  (dashboard-setup-startup-hook))

(use-package helpful)

(use-package sideline)

(provide 'xyz-ui)
;;; xyz-ui.el ends here
