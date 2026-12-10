;;; early-init.el --- 早期初始化（Emacs 27+ 在 init.el 之前执行）. -*- lexical-binding: t; -*-

;; straight.el 完全替代 package.el 承担包管理职责。
;; 禁用 package.el 在启动时自动加载包，避免两套包管理器互相干扰。
;; 这是 straight.el 官方文档要求的第一步，属于包管理基础设置而非业务配置。
(setq package-enable-at-startup nil)

;;; early-init.el ends here
