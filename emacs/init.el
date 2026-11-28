;;; init.el --- Minimal sane defaults -*- lexical-binding: t; -*-

;; ---------- Packages ----------

(require 'package)

(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/")
             t)

;; package-enable-at-startup is disabled in early-init.el.
(package-initialize)


;; ---------- Customisation ----------

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror 'nomessage)


;; ---------- Authentication ----------

(setq auth-sources
      (list (expand-file-name "~/.authinfo.gpg"))
      epa-file-encrypt-to '("raelie@fastmail.co.uk"))


;; ---------- Interface ----------

(setq inhibit-startup-screen t
      initial-scratch-message nil
      ring-bell-function #'ignore
      use-short-answers t
      use-dialog-box nil
      use-file-dialog nil
      highlight-nonselected-windows nil
      cursor-in-non-selected-windows nil
      read-process-output-max (* 1024 1024))

(column-number-mode 1)
(show-paren-mode 1)
(setq show-paren-delay 0)

;; No global line numbers.
(global-display-line-numbers-mode 0)
(setq display-line-numbers-width-start t)

;; Faster redisplay for LTR-only text.
(setq-default bidi-paragraph-direction 'left-to-right
              bidi-display-reordering nil)
(setq bidi-inhibit-bpa t)

;; Vertical minibuffer completion (M-x, C-x C-f, C-x b, etc.).
(fido-vertical-mode 1)

;; Inline completion suggestions in buffers.
(global-completion-preview-mode 1)

(setq which-key-idle-delay 0.5
      which-key-show-early-on-C-h t)

(which-key-mode 1)

;; ---------- Editing ----------

;; Prefer spaces over tabs.
(setq-default indent-tabs-mode nil
              tab-width 4
              standard-indent 4)

;; Automatic indentation and bracket pairing.
(electric-indent-mode 1)
(electric-pair-mode 1)

;; Typing over a selection replaces it.
(delete-selection-mode 1)

;; Sensible whitespace defaults.
(setq sentence-end-double-space nil
      require-final-newline t)


;; ---------- Files and Persistence ----------

;; Keep backups out of the working directories.
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups/" user-emacs-directory)))
      backup-by-copying t
      delete-old-versions t
      kept-new-versions 6
      kept-old-versions 2
      version-control t)

;; Remember useful state between sessions.
(setq history-length 200
      recentf-max-saved-items 200
      recentf-max-menu-items 20)

(savehist-mode 1)
(save-place-mode 1)
(recentf-mode 1)

;; Refresh buffers when their files change externally.
(global-auto-revert-mode 1)

;; Undo window configuration changes.
(winner-mode 1)


;; ---------- Theme ----------

(add-to-list 'custom-theme-load-path
             (expand-file-name "themes/" user-emacs-directory))

(load-theme 'zhixu t)


;; ---------- Prose ----------

(add-hook 'text-mode-hook #'flyspell-mode)
(add-hook 'org-mode-hook #'flyspell-mode)

;; Spellcheck comments and docstrings in programming buffers.
(add-hook 'prog-mode-hook #'flyspell-prog-mode)

(use-package zig-ts-mode :ensure t)


;;; init.el ends here
