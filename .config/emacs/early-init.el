;;; early-init.el --- Fast, flicker-free Marathon UI bootstrap -*- lexical-binding: t; -*-

;; Defer garbage collection and file-name handlers during startup
(defvar default-file-name-handler-alist file-name-handler-alist)
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6
      file-name-handler-alist nil)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1
                  file-name-handler-alist default-file-name-handler-alist)))

;; Prevent implied frame resizing when changing fonts or UI elements
(setq frame-inhibit-implied-resize t
      inhibit-startup-screen t
      inhibit-startup-message t
      inhibit-startup-echo-area-message user-login-name
      initial-scratch-message nil)

;; Strip UI chrome and paint Marathon dark background before frame creation
(setq default-frame-alist
      '((font . "JetBrainsMono NF-14")
		(background-color . "#101214")
        (foreground-color . "#EAECEF")
        (cursor-color . "#C8FF00")
        (menu-bar-lines . 0)
        (tool-bar-lines . 0)
        (vertical-scroll-bars . nil)
        (horizontal-scroll-bars . nil)
        (internal-border-width . 0)))

(setq tool-bar-mode nil
      menu-bar-mode nil
      scroll-bar-mode nil)

;; Silence native-comp warnings
(setq native-comp-async-report-warnings-errors 'silent)

;;; early-init.el ends here
