;;; init.el --- Marathon Emacs 30+ (Code/Compile + Org/Calendar) -*- lexical-binding: t; -*-

;; ========================================================================== ;;
;; ==                         1. CORE SETTINGS                             == ;;
;; ========================================================================== ;;

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file) (load custom-file 'noerror))

(setq-default
 tab-width 4
 indent-tabs-mode nil
 fill-column 80
 truncate-lines t
 cursor-in-non-selected-windows nil)

(setq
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
 redisplay-skip-fontification-on-input t)

;; Keep shell-file-name default on Windows so compile/grep don't break
(when (eq system-type 'windows-nt)
  (setq explicit-shell-file-name "pwsh"))

;; Built-in minor modes
(global-hl-line-mode 1)
(electric-pair-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
;;(global-completion-preview-mode 1)

;; Sharp 1px window dividers & minimal fringe
(setq window-divider-default-places t
      window-divider-default-right-width 1
      window-divider-default-bottom-width 1)
(window-divider-mode 1)
(set-fringe-mode 4)

;; ========================================================================== ;;
;; ==                         2. PACKAGE SETUP                             == ;;
;; ========================================================================== ;;

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; ========================================================================== ;;
;; ==                     3. MARATHON HIGH-CONTRAST UI                     == ;;
;; ========================================================================== ;;

(defconst marathon-palette
  '((bg      . "#101214")
    (bg-alt  . "#181B20")
    (surface . "#22272E")
    (border  . "#30363D")
    (fg      . "#EAECEF")
    (muted   . "#6E7681")
    (volt    . "#C8FF00")
    (signal  . "#FF3B1D")
    (cyan    . "#00E5FF")
    (amber   . "#FFD600")
    (mint    . "#7EE787")
    (violet  . "#C4B5FD")
    (white   . "#FFFFFF"))
  "Color palette for the Marathon high-contrast HUD theme.")

(defun marathon--c (name)
  "Retrieve hex color NAME from `marathon-palette'."
  (alist-get name marathon-palette))

(deftheme marathon "Marathon high-contrast HUD theme.")

(let-alist marathon-palette
  (custom-theme-set-faces
   'marathon
   ;; Core UI
   `(default ((t (:foreground ,.fg :background ,.bg))))
   `(cursor ((t (:background ,.volt))))
   `(fringe ((t (:background ,.bg :foreground ,.muted))))
   `(hl-line ((t (:background ,.bg-alt))))
   `(region ((t (:foreground ,.bg :background ,.fg))))
   `(shadow ((t (:foreground ,.muted))))
   `(link ((t (:foreground ,.cyan :underline t))))
   `(match ((t (:foreground ,.bg :background ,.amber :weight bold))))
   `(isearch ((t (:foreground ,.white :background ,.signal :weight bold))))
   `(lazy-highlight ((t (:foreground ,.bg :background ,.volt :weight bold))))
   `(minibuffer-prompt ((t (:foreground ,.volt :weight bold))))
   `(window-divider ((t (:foreground ,.border))))
   `(window-divider-first-pixel ((t (:foreground ,.border))))
   `(window-divider-last-pixel ((t (:foreground ,.border))))
   `(vertical-border ((t (:foreground ,.border))))

   ;; Line Numbers & Parens
   `(line-number ((t (:foreground ,.border :background ,.bg))))
   `(line-number-current-line ((t (:foreground ,.volt :background ,.bg-alt :weight bold))))
   `(show-paren-match ((t (:foreground ,.bg :background ,.cyan :weight bold))))
   `(show-paren-mismatch ((t (:foreground ,.white :background ,.signal :weight bold))))

   ;; Mode-line & Header-line (Dark HUD rail)
   `(mode-line ((t (:foreground ,.fg :background ,.bg :overline ,.border :box nil))))
   `(mode-line-inactive ((t (:foreground ,.muted :background ,.bg-alt :overline ,.bg-alt :box nil))))
   `(header-line ((t (:foreground ,.fg :background ,.bg-alt :underline ,.border))))

   ;; Tab-bar
   `(tab-bar ((t (:background ,.bg :foreground ,.muted))))
   `(tab-bar-tab ((t (:background ,.surface :foreground ,.volt :weight bold))))
   `(tab-bar-tab-inactive ((t (:background ,.bg-alt :foreground ,.muted))))

   ;; Hover / Eldoc-box
   `(eldoc-box-body ((t (:background ,.bg-alt :foreground ,.fg))))
   `(eldoc-box-border ((t (:background ,.volt))))

   ;; Completion / Icomplete / Corfu
   `(completions-common-part ((t (:foreground ,.cyan :weight bold))))
   `(icomplete-selected-match ((t (:foreground ,.bg :background ,.volt :weight bold))))
   `(icomplete-first-match ((t (:foreground ,.cyan :weight bold))))
   `(corfu-default ((t (:background ,.bg-alt :foreground ,.fg))))
   `(corfu-current ((t (:background ,.volt :foreground ,.bg :weight bold))))
   `(corfu-bar ((t (:background ,.muted))))
   `(corfu-border ((t (:background ,.border))))

   ;; Which-key
   `(which-key-key-face ((t (:foreground ,.volt :weight bold))))
   `(which-key-separator-face ((t (:foreground ,.muted))))
   `(which-key-group-description-face ((t (:foreground ,.cyan :weight bold))))
   `(which-key-command-description-face ((t (:foreground ,.fg))))

;; Syntax
   `(font-lock-comment-face ((t (:foreground ,.muted :slant italic))))
   `(font-lock-doc-face ((t (:foreground ,.muted :slant italic))))
   `(font-lock-constant-face ((t (:foreground ,.violet))))
   `(font-lock-number-face ((t (:foreground ,.violet))))
   `(font-lock-string-face ((t (:foreground ,.mint))))
   `(font-lock-variable-name-face ((t (:foreground ,.fg))))
   `(font-lock-variable-use-face ((t (:foreground ,.fg))))
   `(font-lock-property-name-face ((t (:foreground ,.fg :slant italic))))
   `(font-lock-function-name-face ((t (:foreground ,.volt :weight bold))))
   `(font-lock-function-call-face ((t (:foreground ,.volt))))
   `(font-lock-keyword-face ((t (:foreground ,.cyan :weight bold))))
   `(font-lock-builtin-face ((t (:foreground ,.cyan :weight bold))))
   `(font-lock-type-face ((t (:foreground ,.amber))))
   `(font-lock-operator-face ((t (:foreground ,.cyan))))
   `(font-lock-punctuation-face ((t (:foreground ,.muted))))
   `(font-lock-warning-face ((t (:foreground ,.amber :weight bold))))
   `(error ((t (:foreground ,.signal :weight bold))))
   `(warning ((t (:foreground ,.amber :weight bold))))
   `(success ((t (:foreground ,.volt :weight bold))))


   ;; Compilation & Flymake
   `(compilation-error ((t (:foreground ,.signal :weight bold))))
   `(compilation-warning ((t (:foreground ,.amber :weight bold))))
   `(compilation-info ((t (:foreground ,.cyan))))
   `(compilation-line-number ((t (:foreground ,.volt))))
   `(flymake-error ((t (:underline (:style wave :color ,.signal)))))
   `(flymake-warning ((t (:underline (:style wave :color ,.amber)))))
   `(flymake-note ((t (:underline (:style wave :color ,.cyan)))))
   `(flymake-end-of-line-diagnostics-face ((t (:foreground ,.muted :slant italic))))

   ;; Dired
   `(dired-directory ((t (:foreground ,.cyan :weight bold))))
   `(dired-marked ((t (:foreground ,.bg :background ,.volt :weight bold))))
   `(dired-flagged ((t (:foreground ,.white :background ,.signal :weight bold))))

   ;; Org
   `(org-level-1 ((t (:foreground ,.volt :weight bold))))
   `(org-level-2 ((t (:foreground ,.cyan :weight bold))))
   `(org-level-3 ((t (:foreground ,.amber :weight bold))))
   `(org-todo ((t (:foreground ,.signal :weight bold))))
   `(org-done ((t (:foreground ,.muted :weight bold))))
   `(org-date ((t (:foreground ,.cyan :underline t))))
   `(org-code ((t (:foreground ,.amber :background ,.bg-alt))))
   `(org-verbatim ((t (:foreground ,.cyan :background ,.bg-alt))))
   `(org-block ((t (:background ,.bg-alt :extend t))))
   `(org-block-begin-line ((t (:foreground ,.muted :background ,.surface :extend t))))
   `(org-block-end-line ((t (:foreground ,.muted :background ,.surface :extend t))))

   ;; Avy
   `(avy-lead-face ((t (:background ,.signal :foreground ,.white :weight bold))))
   `(avy-lead-face-0 ((t (:background ,.volt :foreground ,.bg :weight bold))))
   `(avy-lead-face-1 ((t (:background ,.cyan :foreground ,.bg :weight bold))))
   `(avy-lead-face-2 ((t (:background ,.amber :foreground ,.bg :weight bold))))))

(provide-theme 'marathon)
(enable-theme 'marathon)

;; ========================================================================== ;;
;; ==                       4. TELEMETRY MODE-LINE                         == ;;
;; ========================================================================== ;;

(defun marathon--evil-spec ()
  "Return (LABEL . FACE-PLIST) for the current Evil state."
  (let ((state (if (bound-and-true-p evil-mode) evil-state 'emacs))
        (bg    (marathon--c 'bg))
        (white (marathon--c 'white)))
    (pcase state
      ('normal   (cons "▌ NORMAL "  `(:foreground ,bg    :background ,(marathon--c 'volt)   :weight bold)))
      ('insert   (cons "▌ INSERT "  `(:foreground ,bg    :background ,(marathon--c 'cyan)   :weight bold)))
      ('visual   (cons "▌ VISUAL "  `(:foreground ,bg    :background ,(marathon--c 'amber)  :weight bold)))
      ('replace  (cons "▌ REPLACE " `(:foreground ,white :background ,(marathon--c 'signal) :weight bold)))
      ('operator (cons "▌ OP "      `(:foreground ,bg    :background ,(marathon--c 'fg)     :weight bold)))
      ('motion   (cons "▌ MOTION "  `(:foreground ,bg    :background ,(marathon--c 'fg)     :weight bold)))
      (_         (cons "▌ EMACS "   `(:foreground ,bg    :background ,(marathon--c 'fg)     :weight bold))))))

(defun marathon--ml-macro ()
  "Return a Signal-red badge when recording a keyboard macro."
  (when defining-kbd-macro
    (propertize " ● REC "
                'face `(:foreground ,(marathon--c 'white)
                        :background ,(marathon--c 'signal)
                        :weight bold))))

(defun marathon--ml-vc ()
  "Return formatted Git/VC branch segment."
  (when vc-mode
    (let* ((raw (string-trim (substring-no-properties vc-mode)))
           (branch (replace-regexp-in-string "^Git[-:]" "" raw)))
      (concat
       (propertize " GIT//" 'face `(:foreground ,(marathon--c 'muted) :background ,(marathon--c 'surface)))
       (propertize (format "%s " branch)
                   'face `(:foreground ,(marathon--c 'cyan) :background ,(marathon--c 'surface) :weight bold))))))

(defun marathon--ml-buffer ()
  "Return buffer name plus telemetry status flags ([MOD], [RO], [NARROW])."
  (let ((bg (marathon--c 'bg-alt)))
    (concat
     (propertize " %b " 'face `(:foreground ,(marathon--c 'white) :background ,bg :weight bold))
     (when (buffer-modified-p)
       (propertize "[MOD] " 'face `(:foreground ,(marathon--c 'signal) :background ,bg :weight bold)))
     (when buffer-read-only
       (propertize "[RO] " 'face `(:foreground ,(marathon--c 'amber) :background ,bg :weight bold)))
     (when (buffer-narrowed-p)
       (propertize "[NARROW] " 'face `(:foreground ,(marathon--c 'cyan) :background ,bg :weight bold))))))

(defun marathon--ml-flymake ()
  "Return compact Flymake error/warning telemetry when active."
  (when (bound-and-true-p flymake-mode)
    (let ((err 0) (wrn 0))
      (dolist (d (flymake-diagnostics))
        (pcase (flymake-diagnostic-type d)
          (:error   (setq err (1+ err)))
          (:warning (setq wrn (1+ wrn)))))
      (cond
       ((> err 0)
        (propertize (format " E:%d W:%d " err wrn)
                    'face `(:foreground ,(marathon--c 'white)
                            :background ,(marathon--c 'signal)
                            :weight bold)))
       ((> wrn 0)
        (propertize (format " W:%d " wrn)
                    'face `(:foreground ,(marathon--c 'bg)
                            :background ,(marathon--c 'amber)
                            :weight bold)))
       (t
        (propertize " SYS:OK "
                    'face `(:foreground ,(marathon--c 'volt)
                            :background ,(marathon--c 'bg-alt))))))))

(defun marathon--ml-mode ()
  "Return uppercase major-mode and buffer size."
  (let ((mode (upcase (format-mode-line mode-name))))
    (concat
     (propertize (format " %s " mode)
                 'face `(:foreground ,(marathon--c 'cyan) :background ,(marathon--c 'surface) :weight bold))
     (propertize " %I "
                 'face `(:foreground ,(marathon--c 'muted) :background ,(marathon--c 'bg-alt))))))

(defun marathon-mode-line-render ()
  "Render active HUD mode-line or dimmed inactive mode-line."
  (if (mode-line-window-selected-p)
      (let* ((spec (marathon--evil-spec))
             (badge-face (cdr spec)))
        (list
         (propertize (car spec) 'face badge-face)
         (or (marathon--ml-macro) "")
         (or (marathon--ml-vc) "")
         (marathon--ml-buffer)
         'mode-line-format-right-align
         (or (marathon--ml-flymake) "")
         (marathon--ml-mode)
         (propertize " %l:%c // %p " 'face badge-face)))
    (list
     (propertize " ░ %b " 'face `(:foreground ,(marathon--c 'muted)))
     'mode-line-format-right-align
     (propertize " %l:%c " 'face `(:foreground ,(marathon--c 'muted))))))

(setq-default mode-line-format '((:eval (marathon-mode-line-render))))


;; ========================================================================== ;;
;; ==                     4. COMPLETION & WHICH-KEY                        == ;;
;; ========================================================================== ;;

(setq completion-styles '(basic partial-completion flex)
      completion-category-overrides '((file (styles basic partial-completion flex)))
      icomplete-delay-completions-threshold 0
      icomplete-compute-delay 0
      icomplete-show-matches-on-no-input t
      icomplete-hide-common-prefix nil
      icomplete-prospects-height 10
      icomplete-separator "\n"
      icomplete-with-completion-tables t
      read-buffer-completion-ignore-case t
      read-file-name-completion-ignore-case t)
(icomplete-vertical-mode 1)

(with-eval-after-load 'icomplete
  (define-key icomplete-minibuffer-map (kbd "RET") #'icomplete-force-complete-and-exit)
  (define-key icomplete-minibuffer-map (kbd "C-n") #'icomplete-forward-completions)
  (define-key icomplete-minibuffer-map (kbd "C-p") #'icomplete-backward-completions)
  (define-key icomplete-minibuffer-map (kbd "TAB") #'icomplete-force-complete))

(setq which-key-idle-delay 0.4
      which-key-separator " -> "
      which-key-prefix-prefix "+")
(which-key-mode 1)

(setq tab-always-indent 'complete) ;; TAB indents, or completes if already indented

(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.15)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'first)
  :bind
  (:map corfu-map
        ("C-n" . corfu-next)
        ("C-p" . corfu-previous)
        ("TAB" . corfu-insert)
        ("RET" . corfu-insert)
        ("C-y" . corfu-insert))
  :init
  (global-corfu-mode 1)
  (corfu-popupinfo-mode 1)) ;; Shows docs next to completion candidates

(use-package cape
  :ensure t
  :init
  ;; Fallback backends when Eglot isn't running (buffer words, files, keywords)
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-keyword))

;; ========================================================================== ;;
;; ==               5. CODE, COMPILE, EGLOT & LANGUAGES                    == ;;
;; ========================================================================== ;;

(when (executable-find "rg")
  (setq xref-search-program 'ripgrep))

(use-package compile
  :ensure nil
  :defer t
  :custom
  (compilation-scroll-output 'first-error)
  (compilation-always-kill t)
  (compilation-ask-about-save nil)
  (compilation-auto-jump-to-first-error nil)
  (next-error-message-highlight t)
  :config
  (require 'ansi-color)
  (add-hook 'compilation-filter-hook #'ansi-color-compilation-filter))

(use-package flymake
  :ensure nil
  :defer t
  :custom
  ;; Emacs 30 built-in inline virtual text diagnostics
  (flymake-show-diagnostics-at-end-of-line 'short))

(use-package eldoc
  :ensure nil
  :custom
  ;; Combine Flymake diagnostics and Eglot docs instead of one hiding the other
  (eldoc-documentation-strategy 'eldoc-documentation-compose-eagerly)
  (eldoc-echo-area-use-multiline-p nil))

(use-package eldoc-box
  :ensure t
  :defer t
  :custom
  (eldoc-box-clear-with-C-g t)
  (eldoc-box-max-pixel-width 650)
  (eldoc-box-max-pixel-height 450))

(use-package eglot
  :ensure nil
  :defer t
  :custom
  (eglot-autoshutdown t)
  (eglot-events-buffer-config '(:size 0 :format full))
  (eglot-extend-to-xref t))

(use-package dired
  :ensure nil
  :defer t
  :custom
  (dired-dwim-target t)
  (dired-kill-when-opening-new-dired-buffer t)
  (dired-listing-switches
   (if (eq system-type 'windows-nt) "-alh" "-alh --group-directories-first"))
  :hook
  (dired-mode . dired-hide-details-mode))

(use-package magit
  :ensure t
  :commands (magit-status magit-dispatch magit-file-dispatch))

;; Tree-sitter & Language Modes
(with-eval-after-load 'treesit
  (add-to-list 'treesit-language-source-alist
               '(odin "https://github.com/tree-sitter-grammars/tree-sitter-odin")))

;; Updated rust-ts-mode hook to also start Eglot
(use-package rust-ts-mode
  :ensure nil
  :mode "\\.rs\\'"
  :hook (rust-ts-mode . (lambda ()
                          (setq-local compile-command "cargo build")
                          (eglot-ensure))))

(use-package c-ts-mode
  :ensure nil
  :mode "\\.c\\'"
  :hook (c-ts-mode . eglot-ensure))

(use-package zig-ts-mode
  :ensure t
  :mode "\\.zig\\'")

(use-package elixir-ts-mode
  :ensure t
  :hook (elixir-ts-mode . eglot-ensure))

(use-package gleam-ts-mode
  :ensure t
  :hook (gleam-ts-mode . eglot-ensure))

(use-package odin-ts-mode
  :ensure t
  :vc (:url "https://github.com/Sampie159/odin-ts-mode")
  :mode "\\.odin\\'"
  :hook (odin-ts-mode . eglot-ensure))

;; ========================================================================== ;;
;; ==             6. ORG, AGENDA, CALENDAR & WRITING                       == ;;
;; ========================================================================== ;;

(defconst marathon-org-dir (expand-file-name "~/orgfiles/"))

(use-package org
  :ensure nil
  :defer t
  :custom
  (org-directory marathon-org-dir)
  (org-agenda-files (list marathon-org-dir))
  (org-default-notes-file (expand-file-name "refile.org" marathon-org-dir))
  (org-startup-indented t)
  (org-hide-emphasis-markers t)
  (org-log-done 'time)
  (org-capture-templates
   '(("t" "Task" entry (file+headline org-default-notes-file "Tasks")
      "* TODO %?\n  CREATED: %U\n")
     ("m" "Meeting" entry (file+headline org-default-notes-file "Meetings")
      "* %? :meeting:\n  %^T\n")
     ("n" "Note" entry (file+headline org-default-notes-file "Notes")
      "* %?\n  %U\n"))))

(use-package org-modern
  :ensure t
  :after org
  :config
  (global-org-modern-mode 1))

(use-package org-agenda
  :ensure nil
  :defer t
  :custom
  (org-agenda-start-on-weekday 1)
  (org-agenda-include-diary t)
  :config
  (with-eval-after-load 'evil
    (evil-set-initial-state 'org-agenda-mode 'motion)
    (evil-define-key 'motion org-agenda-mode-map
      (kbd "j")   #'org-agenda-next-line
      (kbd "k")   #'org-agenda-previous-line
      (kbd "RET") #'org-agenda-switch-to
      (kbd "q")   #'org-agenda-quit)))

(use-package calendar
  :ensure nil
  :commands (calendar)
  :custom
  (calendar-week-start-day 1)
  (calendar-date-style 'european)
  :config
  (with-eval-after-load 'evil
    (evil-set-initial-state 'calendar-mode 'motion)
    (evil-define-key 'motion calendar-mode-map
      (kbd "h") #'calendar-backward-day
      (kbd "l") #'calendar-forward-day
      (kbd "j") #'calendar-forward-week
      (kbd "k") #'calendar-backward-week
      (kbd "q") #'calendar-exit)))

;; Desktop notifications for Org Agenda appointments
(defun marathon-appt-notify (min-to-app _new-time msg)
  "Send a native desktop notification for an upcoming Org appointment."
  (let ((title (format "Org Event (in %s min)" min-to-app))
        (body  (format "%s" msg)))
    (cond
     ((and (eq system-type 'gnu/linux) (require 'notifications nil t))
      (notifications-notify :title title :body body :urgency 'normal))
     ((and (eq system-type 'windows-nt) (fboundp 'w32-notification-notify))
      (w32-notification-notify :title title :body body))
     (t
      (message "%s: %s" title body)))))

(defun marathon-sync-appt ()
  "Sync Org Agenda events to appt."
  (require 'org-agenda)
  (appt-activate 1)
  (org-agenda-to-appt t))

(defun marathon-maybe-sync-appt ()
  "Re-sync appt only when saving an Org file inside `marathon-org-dir'."
  (when (and buffer-file-name
             (file-in-directory-p buffer-file-name marathon-org-dir))
    (marathon-sync-appt)))

(use-package appt
  :ensure nil
  :defer t
  :custom
  (appt-message-warning-time 10)
  (appt-display-interval 10)
  (appt-display-mode-line nil)
  (appt-disp-window-function #'marathon-appt-notify)
  (appt-delete-window-function #'ignore))

(add-hook 'org-agenda-finalize-hook #'marathon-sync-appt)
(add-hook 'org-mode-hook
          (lambda ()
            (add-hook 'after-save-hook #'marathon-maybe-sync-appt nil t)))

;; Writing: Aspell + Visual Line + Zen Mode
(setq ispell-program-name "aspell"
      ispell-dictionary "en_GB"
      ispell-extra-args '("--sug-mode=ultra" "--lang=en_GB"))

(add-hook 'text-mode-hook
          (lambda ()
            (visual-line-mode 1)
            (when (executable-find ispell-program-name)
              (flyspell-mode 1))))

(defvar-local marathon-zen-enabled nil)
(defun marathon-toggle-zen ()
  "Center the current buffer at ~55% width using window margins."
  (interactive)
  (setq marathon-zen-enabled (not marathon-zen-enabled))
  (if marathon-zen-enabled
      (let ((margin (max 0 (/ (- (window-total-width) (floor (* (window-total-width) 0.55))) 2))))
        (set-window-margins nil margin margin))
    (set-window-margins nil 0 0)))

;; ========================================================================== ;;
;; ==                       7. EVIL & KEYBINDINGS                          == ;;
;; ========================================================================== ;;

(use-package evil
  :ensure t
  :init
  (setq evil-want-integration t
        evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-undo-system 'undo-redo
        evil-respect-visual-line-mode t)
  :config
  (evil-mode 1)
  (evil-set-leader '(normal visual motion) (kbd "SPC"))

  ;; Navigation & Hover
  (evil-define-key 'normal 'global
    (kbd "-")  #'dired-jump
    (kbd "K")  #'eldoc-box-help-at-point
    (kbd "]e") #'next-error
    (kbd "[e") #'previous-error
    (kbd "]d") #'flymake-goto-next-error
    (kbd "[d") #'flymake-goto-prev-error)

  ;; Compile -> Check -> Edit -> Repeat
  (evil-define-key 'normal 'global
    (kbd "<leader>cc") #'project-compile
    (kbd "<leader>cC") #'compile
    (kbd "<leader>cr") #'recompile
    (kbd "<leader>ck") #'kill-compilation
    (kbd "<leader>xx") #'first-error)

  ;; LSP / Eglot
  (evil-define-key 'normal 'global
    (kbd "<leader>la") #'eglot-code-actions
    (kbd "<leader>lr") #'eglot-rename
    (kbd "<leader>lf") #'eglot-format
    (kbd "<leader>ld") #'flymake-show-buffer-diagnostics)

  ;; Inside (use-package evil :config ...)
  (define-key evil-insert-state-map (kbd "C-n") nil)
  (define-key evil-insert-state-map (kbd "C-p") nil)
  (define-key evil-insert-state-map (kbd "C-SPC") #'completion-at-point)

  
  ;; Git
  (evil-define-key 'normal 'global
    (kbd "<leader>gm") #'magit-status)

  ;; Buffers
  (evil-define-key 'normal 'global
    (kbd "<leader>bb") #'switch-to-buffer
    (kbd "<leader>bc") #'kill-current-buffer)

  ;; Quick Access
  (evil-define-key '(normal motion) 'global
    (kbd "<leader>SPC") #'execute-extended-command  ;; M-x without the chord
    (kbd "<leader>.")   #'find-file                 ;; Open any file
    (kbd "<leader>,")   #'switch-to-buffer          ;; Fast buffer switch
    (kbd "<leader>`")   #'evil-switch-to-windows-last-buffer) ;; Ping-pong last buffer

  ;; Windows (splits, movement, balance)
  (evil-define-key '(normal motion) 'global
    (kbd "<leader>wv") #'split-window-right
    (kbd "<leader>ws") #'split-window-below
    (kbd "<leader>wd") #'delete-window
    (kbd "<leader>wo") #'delete-other-windows
    (kbd "<leader>w=") #'balance-windows
    (kbd "<leader>wh") #'evil-window-left
    (kbd "<leader>wj") #'evil-window-down
    (kbd "<leader>wk") #'evil-window-up
    (kbd "<leader>wl") #'evil-window-right)

  ;; Help & Self-Discovery (your built-in Emacs manual)
  (evil-define-key '(normal motion) 'global
    (kbd "<leader>hk") #'describe-key
    (kbd "<leader>hf") #'describe-function
    (kbd "<leader>hv") #'describe-variable
    (kbd "<leader>hm") #'describe-mode
    (kbd "<leader>hi") #'info
    (kbd "<leader>hb") #'describe-bindings)

  ;; Config / Quit
  (evil-define-key 'normal 'global
    (kbd "<leader>fe") (lambda () (interactive) (find-file user-init-file))
    (kbd "<leader>fR") (lambda () (interactive) (load-file user-init-file))
    (kbd "<leader>qq") #'save-buffers-kill-terminal)

  ;; Find
  (evil-define-key 'normal 'global
    (kbd "<leader>ff") #'project-find-file
    (kbd "<leader>fg") #'project-find-regexp
    (kbd "<leader>fb") #'switch-to-buffer
    (kbd "<leader>fr") #'recentf-open
    (kbd "<leader>fi") #'imenu
    (kbd "<leader>fl") #'occur)

  ;; Org & Calendar
  (evil-define-key '(normal motion) 'global
    (kbd "<leader>oa") #'org-agenda
    (kbd "<leader>oc") #'org-capture
    (kbd "<leader>ol") #'org-store-link
    (kbd "<leader>oe") #'org-export-dispatch
    (kbd "<leader>oC") #'calendar)

  ;; Writing & UI
  (evil-define-key 'normal 'global
    (kbd "<leader>uz") #'marathon-toggle-zen
    (kbd "<leader>ss") #'flyspell-mode)

  (which-key-add-key-based-replacements
    "SPC b" "Buffers"
    "SPC c" "Compile"
    "SPC f" "Find"
    "SPC h" "Help"
    "SPC q" "Quit"
    "SPC w" "Windows"
    "SPC g" "Git"
    "SPC l" "LSP"
    "SPC o" "Org & Calendar"
    "SPC s" "Spell"
    "SPC u" "UI"
    "SPC x" "Errors"))

(use-package evil-collection
  :ensure t
  :after evil
  :custom
  ;; Prevent modes (Help, Info, Dired, etc.) from hijacking your SPC leader
  (evil-collection-key-blacklist '("SPC"))
  ;; Keep minibuffer using your icomplete C-n/C-p bindings instead of Evil
  (evil-collection-setup-minibuffer nil)
  :config
  (evil-collection-init))


(use-package evil-surround
  :ensure t
  :after evil
  :config
  (global-evil-surround-mode 1))
;; Usage: ysiw" (surround word with "), cs"' (change " to '), ds" (delete "), S" (in visual mode)

(use-package avy
  :ensure t
  :custom
  (avy-background t)        ;; Dim buffer while jumping for high contrast
  (avy-style 'at-full)
  (avy-timeout-seconds 0.3) ;; Snappy timer for avy-goto-char-timer
  :config
  (evil-define-key '(normal visual motion) 'global
    (kbd "gs") #'avy-goto-char-timer ;; Type 1-2+ chars, then jump label
    (kbd "gl") #'avy-goto-line))

(use-package evil-commentary
  :ensure t
  :after evil
  :config
  (evil-commentary-mode 1))

;; Terminal
(use-package ghostel
  :ensure t)

;;; init.el ends here
