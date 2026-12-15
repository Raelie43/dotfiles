;;; early-init.el --- Fast, flicker-free Marathon UI bootstrap -*- lexical-binding: t; -*-

;; 1. Defer GC & file-name handlers during startup
(defvar marathon--file-name-handler-alist file-name-handler-alist)
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6
      file-name-handler-alist nil
      read-process-output-max (* 4 1024 1024) ; 4MB chunks for Eglot/rg/Magit
      process-adaptive-read-buffering nil
      load-prefer-newer t)

(add-hook 'emacs-startup-hook
          (lambda ()
            ;; 32MB threshold keeps Eglot + Tree-sitter smooth without pauses
            (setq gc-cons-threshold (* 32 1024 1024)
                  gc-cons-percentage 0.1
                  file-name-handler-alist marathon--file-name-handler-alist)))

;; Collect garbage when Emacs loses focus (prevents mid-typing pauses)
(add-function :after after-focus-change-function
              (lambda () (unless (frame-focus-state) (garbage-collect))))

;; 2. Prevent implied frame resizing, startup clutter, and font-cache freezes
(setq frame-inhibit-implied-resize t
      inhibit-startup-screen t
      inhibit-startup-message t
      inhibit-startup-echo-area-message user-login-name
      initial-scratch-message nil
      inhibit-compacting-font-caches t
      package-enable-at-startup nil
      package-native-compile t
      native-comp-async-report-warnings-errors 'silent)

;; 3. Strip UI chrome and paint Marathon dark background before frame creation
(setq default-frame-alist
      '((background-color . "#101214")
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

;;; early-init.el ends here
