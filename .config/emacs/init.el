;;; init.el --- Marathon Emacs 30+ (Emacs-Centric Systems & Web Config) -*- lexical-binding: t; -*-

;; ========================================================================== ;;
;; ==                 1. CORE, PERFORMANCE & OS PARITY                     == ;;
;; ========================================================================== ;;

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file) (load custom-file 'noerror))

(set-charset-priority 'unicode)
(prefer-coding-system 'utf-8)
(setq default-buffer-file-coding-system 'utf-8)

(defconst my/font-candidates
  '("IosevkaTermSlab NF" "JetBrainsMono NF"
    "IosevkaTerm NF" "Iosevka NF" "Consolas" "Monospace"))

(defun my/setup-font (&optional frame)
  "Apply the first available font globally once a GUI frame exists."
  (when (display-graphic-p frame)
    (when-let ((font (seq-find (lambda (f) (find-font (font-spec :family f) frame))
                               my/font-candidates)))
      (set-face-attribute 'default nil
                          :family font
                          :height (if (eq system-type 'windows-nt) 150 160)
                          :weight 'medium))
    (remove-hook 'after-make-frame-functions #'my/setup-font)))

(if (daemonp)
    (add-hook 'after-make-frame-functions #'my/setup-font)
  (my/setup-font))

(setq-default
 tab-width 4
 indent-tabs-mode nil
 fill-column 80
 truncate-lines t
 cursor-in-non-selected-windows nil
 bidi-paragraph-direction 'left-to-right)

(setq
 bidi-inhibit-bpa t
 fast-but-imprecise-scrolling t
 redisplay-skip-fontification-on-input t
 jit-lock-defer-time 0
 vc-handled-backends '(Git)
 global-auto-revert-non-file-buffers t
 use-short-answers t
 ring-bell-function 'ignore
 make-backup-files nil
 auto-save-default nil
 create-lockfiles nil
 case-fold-search t
 select-enable-clipboard t
 split-width-threshold 100
 split-height-threshold nil
 confirm-kill-processes nil
 scroll-margin 4
 scroll-conservatively 101
 auto-window-vscroll nil
 display-line-numbers-type t
 display-line-numbers-width-start t
 window-divider-default-places t
 window-divider-default-right-width 1
 window-divider-default-bottom-width 1
 repeat-exit-timeout 3)

(when (eq system-type 'windows-nt)
  (setq w32-pipe-read-delay 0
        w32-pipe-buffer-size (* 64 1024)
        w32-get-true-file-attributes nil
        w32-use-native-image-API t
        find-program "C:/PROGRA~1/Git/usr/bin/find.exe"
        explicit-shell-file-name (or (executable-find "pwsh") "powershell.exe")
        ls-lisp-dirs-first t))

(dolist (mode '(global-hl-line-mode
                electric-pair-mode
                delete-selection-mode
                repeat-mode
                winner-mode
                recentf-mode
                savehist-mode
                save-place-mode
                global-auto-revert-mode
                global-so-long-mode
                window-divider-mode
                pixel-scroll-precision-mode))
  (funcall mode 1))

(set-fringe-mode 4)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; ========================================================================== ;;
;; ==                         2. PACKAGE SETUP                             == ;;
;; ========================================================================== ;;

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(setq use-package-always-ensure t
      use-package-always-defer t)

;; ========================================================================== ;;
;; ==               3. THEME & ZERO-ALLOCATION MODE-LINE                   == ;;
;; ========================================================================== ;;

(load-theme 'vellum t)

(defconst marathon--ml-rw-str     (propertize "▌ RW "     'face 'marathon-ml-normal))
(defconst marathon--ml-ro-badge   (propertize "▌ RO "     'face 'marathon-ml-ro))
(defconst marathon--ml-ovr-badge  (propertize "▌ OVR "    'face 'marathon-ml-replace))
(defconst marathon--ml-rec-str    (propertize " ● REC "   'face 'marathon-ml-rec))
(defconst marathon--ml-mod-str    (propertize "[MOD] "    'face 'marathon-ml-mod))
(defconst marathon--ml-narrow-str (propertize "[NARROW] " 'face 'marathon-ml-narrow))
(defconst marathon--ml-buf-str    (propertize " %b "      'face 'marathon-ml-buf))
(defconst marathon--ml-size-str   (propertize " %I "      'face 'marathon-ml-size))

(defvar-local marathon--ml-vc-cache "")
(defvar-local marathon--ml-mode-cache "")

(defun marathon--ml-update-vc (&rest _)
  (setq marathon--ml-vc-cache
        (if vc-mode
            (let ((branch (replace-regexp-in-string
                           "^Git[-:]" "" (string-trim (substring-no-properties vc-mode)))))
              (concat (propertize " GIT//" 'face 'marathon-ml-vc-pfx)
                      (propertize (format "%s " branch) 'face 'marathon-ml-vc)))
          "")))

(defun marathon--ml-update-mode (&rest _)
  (setq marathon--ml-mode-cache
        (propertize (format " %s " (upcase (format-mode-line mode-name))) 'face 'marathon-ml-mode)))

(add-hook 'after-change-major-mode-hook #'marathon--ml-update-mode)
(add-hook 'emacs-startup-hook #'marathon--ml-update-mode)
(add-hook 'find-file-hook #'marathon--ml-update-vc)
(add-hook 'after-save-hook #'marathon--ml-update-vc)
(with-eval-after-load 'magit (add-hook 'magit-post-refresh-hook #'marathon--ml-update-vc))

(defun marathon-mode-line-render ()
  "O(1) HUD mode-line renderer using native Emacs buffer states."
  (if (mode-line-window-selected-p)
      (let ((state-badge (cond (buffer-read-only marathon--ml-ro-badge)
                               (overwrite-mode   marathon--ml-ovr-badge)
                               (t                marathon--ml-rw-str)))
            (pos-face    (cond (buffer-read-only 'marathon-ml-ro)
                               (overwrite-mode   'marathon-ml-replace)
                               (t                'marathon-ml-normal))))
        (list
         state-badge
         (if defining-kbd-macro marathon--ml-rec-str "")
         marathon--ml-vc-cache
         marathon--ml-buf-str
         (if (buffer-modified-p) marathon--ml-mod-str "")
         (if (buffer-narrowed-p) marathon--ml-narrow-str "")
         'mode-line-format-right-align
         marathon--ml-mode-cache
         marathon--ml-size-str
         (propertize " %l:%c // %p " 'face pos-face)))
    (list
     (propertize " ░ %b " 'face 'marathon-ml-inactive)
     'mode-line-format-right-align
     (propertize " %l:%c " 'face 'marathon-ml-inactive))))

(setq-default mode-line-format '((:eval (marathon-mode-line-render))))

;; ========================================================================== ;;
;; ==                  4. MODERN EMACS ERGONOMICS                          == ;;
;; ========================================================================== ;;

;; Native friction-reducers
(global-set-key (kbd "C-/") #'undo-only)
(global-set-key (kbd "C-?") #'undo-redo)
(global-set-key (kbd "C-x k") #'kill-current-buffer)
(global-set-key (kbd "M-z") #'zap-up-to-char)
(global-set-key (kbd "C-c d") #'duplicate-dwim)

(use-package vundo
  :bind ("C-x u" . vundo)
  :custom
  (vundo-glyph-alist vundo-unicode-symbols))

(use-package undo-fu-session
  :demand t
  :config (undo-fu-session-global-mode 1))

(use-package avy
  :bind (("M-j"   . avy-goto-char-timer)
         ("M-g l" . avy-goto-line))
  :custom
  (avy-background t)
  (avy-style 'at-full)
  (avy-timeout-seconds 0.3))

(use-package ace-window
  :bind ("M-o" . ace-window)
  :custom
  (aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l))
  (aw-dispatch-always nil))

(use-package expreg
  :bind (("C-=" . expreg-expand)
         ("C--" . expreg-contract)))

(use-package whole-line-or-region
  :demand t
  :config (whole-line-or-region-global-mode 1))

(use-package iedit
  :bind ("C-c i" . iedit-mode))

;; ========================================================================== ;;
;; ==             5. COMPLETION, EMBARK & WHICH-KEY                        == ;;
;; ========================================================================== ;;

(use-package which-key
  :ensure nil
  :demand t
  :custom
  (which-key-idle-delay 0.35)
  (which-key-separator " -> ")
  (which-key-prefix-prefix "+")
  :config (which-key-mode 1))

(use-package orderless
  :demand t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides
   '((file (styles partial-completion)))))

(use-package vertico
  :demand t
  :custom
  (vertico-count 10)
  (vertico-cycle t)
  :bind (:map vertico-map
              ("C-n" . vertico-next)
              ("C-p" . vertico-previous))
  :config (vertico-mode 1))

(use-package marginalia
  :demand t
  :config (marginalia-mode 1))

(use-package consult
  :bind (("C-x b"   . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x p b" . consult-project-buffer)
         ("M-y"     . consult-yank-pop)
         ("M-g g"   . consult-goto-line)
         ("M-g i"   . consult-imenu)
         ("M-s l"   . consult-line)
         ("M-s r"   . consult-ripgrep)
         ("C-c r"   . consult-recent-file))
  :custom
  (consult-narrow-key "<"))

(use-package embark
  :bind (("C-."   . embark-act)
         ("C-;"   . embark-dwim)
         ("C-h B" . embark-bindings))
  :init
  (setq prefix-help-command #'embark-prefix-help-command))

(use-package embark-consult
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

(setq tab-always-indent 'complete)

(use-package corfu
  :demand t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.12)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'prompt)
  (corfu-quit-no-match 'separator)
  (corfu-preview-current nil)
  (corfu-on-exact-match nil)
  (corfu-popupinfo-delay '(0.4 . 0.2))
  :bind (:map corfu-map
              ("C-n"   . corfu-next)
              ("C-p"   . corfu-previous)
              ("M-SPC" . corfu-insert-separator)
              ("TAB"   . corfu-insert)
              ("RET"   . corfu-insert))
  :config
  (global-corfu-mode 1)
  (corfu-history-mode 1)
  (corfu-popupinfo-mode 1))

(use-package cape
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev 90)
  (add-hook 'completion-at-point-functions #'cape-elisp-block 90)
  (add-hook 'completion-at-point-functions #'cape-file 90))

;; ========================================================================== ;;
;; ==       6. LANGUAGES, TREE-SITTER, EGLOT & FORMATTING                  == ;;
;; ========================================================================== ;;

(when (executable-find "rg")
  (setq xref-search-program 'ripgrep))

(use-package compile
  :ensure nil
  :bind (("C-c c" . project-compile)
         ("C-c C" . compile))
  :custom
  (compilation-scroll-output 'first-error)
  (compilation-always-kill t)
  (compilation-ask-about-save nil)
  (compilation-auto-jump-to-first-error nil)
  (compilation-environment '("TERM=xterm-256color"))
  (next-error-message-highlight t)
  (compilation-window-height 12)
  :config
  (require 'ansi-color)
  (add-hook 'compilation-filter-hook #'ansi-color-compilation-filter))

(use-package eldoc
  :ensure nil
  :custom
  (eldoc-idle-delay 0.2)
  (eldoc-documentation-strategy 'eldoc-documentation-compose-eagerly)
  (eldoc-echo-area-use-multiline-p nil))

(use-package eldoc-box
  :bind ("C-c h" . eldoc-box-help-at-point)
  :custom
  (eldoc-box-clear-with-C-g t)
  (eldoc-box-max-pixel-width 650)
  (eldoc-box-max-pixel-height 450))

(use-package dired
  :ensure nil
  :bind ("C-x C-j" . dired-jump)
  :custom
  (dired-dwim-target t)
  (dired-kill-when-opening-new-dired-buffer t)
  (dired-listing-switches (if (eq system-type 'windows-nt) "-alh" "-alh --group-directories-first"))
  :hook (dired-mode . dired-hide-details-mode))

(use-package magit
  :bind ("C-x g" . magit-status))

;; Tree-sitter grammars & remapping
(setq treesit-font-lock-level 4
      major-mode-remap-alist '((c-mode          . c-ts-mode)
                               (c++-mode        . c++-ts-mode)
                               (c-or-c++-mode   . c-or-c++-ts-mode)
                               (html-mode       . html-ts-mode)
                               (mhtml-mode      . html-ts-mode)
                               (css-mode        . css-ts-mode)
                               (javascript-mode . js-ts-mode)
                               (js-mode         . js-ts-mode)
                               (js-json-mode    . json-ts-mode)))

(with-eval-after-load 'treesit
  (dolist (grammar '((c          "https://github.com/tree-sitter/tree-sitter-c")
                     (cpp        "https://github.com/tree-sitter/tree-sitter-cpp")
                     (odin       "https://github.com/tree-sitter-grammars/tree-sitter-odin")
                     (html       "https://github.com/tree-sitter/tree-sitter-html")
                     (css        "https://github.com/tree-sitter/tree-sitter-css")
                     (javascript "https://github.com/tree-sitter/tree-sitter-javascript")
                     (json       "https://github.com/tree-sitter/tree-sitter-json")))
    (add-to-list 'treesit-language-source-alist grammar)))

;; Eglot (LSP)
(use-package eglot
  :ensure nil
  :hook ((c-ts-mode    . eglot-ensure)
         (c++-ts-mode  . eglot-ensure)
         (odin-ts-mode . eglot-ensure)
         (html-ts-mode . eglot-ensure)
         (css-ts-mode  . eglot-ensure)
         (js-ts-mode   . eglot-ensure))
  :custom
  (eglot-autoshutdown t)
  (eglot-events-buffer-config '(:size 0 :format full))
  :config
  (add-to-list 'eglot-server-programs
               '((c-ts-mode c++-ts-mode)
                 . ("clangd" "--background-index" "--clang-tidy"))))

;; C & C++
(use-package c-ts-mode
  :ensure nil
  :mode "\\.[ch]\\'"
  :custom
  (c-ts-mode-indent-style 'k&r)
  (c-ts-mode-indent-offset 4))

;; Odin (installed via Emacs 30 native :vc)
(use-package odin-ts-mode
  :vc (:url "https://github.com/Sampie159/odin-ts-mode")
  :mode "\\.odin\\'")

;; HTML / CSS / JS Web Setup
(use-package html-ts-mode
  :ensure nil
  :mode "\\.html?\\'")

(use-package css-ts-mode
  :ensure nil
  :mode "\\.css\\'"
  :custom
  (css-indent-offset 2))

(use-package js-ts-mode
  :ensure nil
  :mode "\\.[cm]?js\\'"
  :custom
  (js-indent-level 2))

(use-package emmet-mode
  :hook ((html-ts-mode . emmet-mode)
         (css-ts-mode  . emmet-mode)))

(use-package rainbow-mode
  :hook ((css-ts-mode  . rainbow-mode)
         (html-ts-mode . rainbow-mode)))

;; Async formatting on save (clang-format, odinfmt, prettier)
(use-package apheleia
  :demand t
  :config
  (setf (alist-get 'odinfmt apheleia-formatters) '("odinfmt" "-stdin"))
  (add-to-list 'apheleia-mode-alist '(odin-ts-mode . odinfmt))
  (apheleia-global-mode 1))

;; ========================================================================== ;;
;; ==             7. ORG, AGENDA, CALENDAR & WRITING                       == ;;
;; ========================================================================== ;;

(defconst marathon-org-dir (expand-file-name "~/orgfiles/"))

(use-package org
  :ensure nil
  :bind (("C-c o a" . org-agenda)
         ("C-c o c" . org-capture)
         ("C-c o l" . org-store-link))
  :custom
  (org-directory marathon-org-dir)
  (org-agenda-files (list marathon-org-dir))
  (org-default-notes-file (expand-file-name "refile.org" marathon-org-dir))
  (org-startup-indented t)
  (org-hide-emphasis-markers t)
  (org-pretty-entities t)
  (org-return-follows-link t)
  (org-ellipsis " ▾")
  (org-src-fontify-natively t)
  (org-src-tab-acts-natively t)
  (org-edit-src-content-indentation 0)
  (org-log-done 'time)
  (org-capture-templates
   '(("t" "Task" entry (file+headline org-default-notes-file "Tasks") "* TODO %?\n  CREATED: %U\n")
     ("m" "Meeting" entry (file+headline org-default-notes-file "Meetings") "* %? :meeting:\n  %^T\n")
     ("n" "Note" entry (file+headline org-default-notes-file "Notes") "* %?\n  %U\n"))))

(use-package org-modern
  :after org
  :config (global-org-modern-mode 1))

(use-package org-agenda
  :ensure nil
  :custom
  (org-agenda-start-on-weekday 1)
  (org-agenda-include-diary t))

(use-package calendar
  :ensure nil
  :bind ("C-c o C" . calendar)
  :custom
  (calendar-week-start-day 1)
  (calendar-date-style 'european))

(defvar-local marathon-zen-enabled nil)
(defun marathon-toggle-zen ()
  "Toggle distraction-free prose mode."
  (interactive)
  (setq marathon-zen-enabled (not marathon-zen-enabled))
  (if marathon-zen-enabled
      (let ((margin (max 0 (/ (- (window-total-width) (floor (* (window-total-width) 0.55))) 2))))
        (set-window-margins nil margin margin)
        (visual-line-mode 1)
        (display-line-numbers-mode -1)
        (setq-local global-hl-line-mode nil)
        (hl-line-mode -1))
    (set-window-margins nil 0 0)
    (visual-line-mode -1)
    (when (derived-mode-p 'prog-mode) (display-line-numbers-mode 1))
    (kill-local-variable 'global-hl-line-mode)
    (hl-line-mode 1)))

(global-set-key (kbd "C-c z") #'marathon-toggle-zen)
(global-set-key (kbd "C-c e") (lambda () (interactive) (find-file user-init-file)))
(global-set-key (kbd "C-c R") (lambda () (interactive) (load-file user-init-file)))

;; ========================================================================== ;;
;; ==                         8. EXTRAS                                    == ;;
;; ========================================================================== ;;

(use-package circe
  :commands (circe circe-network-connect))

(use-package ghostel
  :commands (ghostel))

;;; init.el ends here
