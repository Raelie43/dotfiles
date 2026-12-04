;;; init.el --- Marathon Emacs 30+ (Code/Compile + Org/Calendar) -*- lexical-binding: t; -*-

;; ========================================================================== ;;
;; ==                           CORE SETTINGS                              == ;;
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
(global-completion-preview-mode 1)

;; Sharp 1px window dividers & minimal fringe
(setq window-divider-default-places t
      window-divider-default-right-width 1
      window-divider-default-bottom-width 1)
(window-divider-mode 1)
(set-fringe-mode 4)

;; ========================================================================== ;;
;; ==                       MARATHON HIGH-CONTRAST UI                      == ;;
;; ========================================================================== ;;

(deftheme marathon "Marathon high-contrast HUD theme.")

(let ((bg      "#101214")
      (bg-alt  "#181B20")
      (surface "#22272E")
      (border  "#30363D")
      (fg      "#EAECEF")
      (muted   "#6E7681")
      (volt    "#C8FF00")
      (signal  "#FF3B1D")
      (cyan    "#00E5FF")
      (amber   "#FFD600")
      (white   "#FFFFFF"))
  (custom-theme-set-faces
   'marathon
   ;; Core UI
   `(default ((t (:foreground ,fg :background ,bg))))
   `(cursor ((t (:background ,volt))))
   `(fringe ((t (:background ,bg :foreground ,muted))))
   `(hl-line ((t (:background ,bg-alt))))
   `(region ((t (:foreground ,bg :background ,fg))))
   `(isearch ((t (:foreground ,white :background ,signal :weight bold))))
   `(lazy-highlight ((t (:foreground ,bg :background ,volt :weight bold))))
   `(minibuffer-prompt ((t (:foreground ,volt :weight bold))))
   `(window-divider ((t (:foreground ,border))))
   `(window-divider-first-pixel ((t (:foreground ,border))))
   `(window-divider-last-pixel ((t (:foreground ,border))))
   `(vertical-border ((t (:foreground ,border))))

   ;; Mode-line
   `(mode-line ((t (:foreground ,bg :background ,fg :weight bold :box nil))))
   `(mode-line-inactive ((t (:foreground ,muted :background ,bg-alt :box nil))))

   ;; Completion / Icomplete
   `(completions-common-part ((t (:foreground ,cyan :weight bold))))
   `(icomplete-selected-match ((t (:foreground ,bg :background ,volt :weight bold))))
   `(icomplete-first-match ((t (:foreground ,cyan :weight bold))))

   ;; Syntax
   `(font-lock-comment-face ((t (:foreground ,muted :slant italic))))
   `(font-lock-doc-face ((t (:foreground ,muted :slant italic))))
   `(font-lock-constant-face ((t (:foreground ,amber))))
   `(font-lock-number-face ((t (:foreground ,amber))))
   `(font-lock-string-face ((t (:foreground ,volt))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-function-name-face ((t (:foreground ,white :weight bold))))
   `(font-lock-keyword-face ((t (:foreground ,cyan :weight bold))))
   `(font-lock-builtin-face ((t (:foreground ,cyan :weight bold))))
   `(font-lock-type-face ((t (:foreground ,fg :underline t))))
   `(font-lock-warning-face ((t (:foreground ,amber :weight bold))))
   `(error ((t (:foreground ,signal :weight bold))))
   `(warning ((t (:foreground ,amber :weight bold))))
   `(success ((t (:foreground ,volt :weight bold))))

   ;; Compilation
   `(compilation-error ((t (:foreground ,signal :weight bold))))
   `(compilation-warning ((t (:foreground ,amber :weight bold))))
   `(compilation-info ((t (:foreground ,cyan))))
   `(compilation-line-number ((t (:foreground ,volt))))

   ;; Dired
   `(dired-directory ((t (:foreground ,cyan :weight bold))))
   `(dired-marked ((t (:foreground ,bg :background ,volt :weight bold))))
   `(dired-flagged ((t (:foreground ,white :background ,signal :weight bold))))

   ;; Org
   `(org-level-1 ((t (:foreground ,volt :weight bold))))
   `(org-level-2 ((t (:foreground ,cyan :weight bold))))
   `(org-level-3 ((t (:foreground ,amber :weight bold))))
   `(org-todo ((t (:foreground ,signal :weight bold))))
   `(org-done ((t (:foreground ,muted :weight bold))))
   `(org-date ((t (:foreground ,cyan :underline t))))))

(provide-theme 'marathon)
(enable-theme 'marathon)

;; ========================================================================== ;;
;; ==                     MARATHON TELEMETRY MODE-LINE                     == ;;
;; ========================================================================== ;;

(defun marathon--evil-spec ()
  "Return (LABEL . FACE) for the current Evil state."
  (let ((state (if (bound-and-true-p evil-mode) evil-state 'emacs)))
    (pcase state
      ('normal   '(" NORMAL "  . (:foreground "#101214" :background "#C8FF00" :weight bold)))
      ('insert   '(" INSERT "  . (:foreground "#101214" :background "#00E5FF" :weight bold)))
      ('visual   '(" VISUAL "  . (:foreground "#101214" :background "#FFD600" :weight bold)))
      ('replace  '(" REPLACE " . (:foreground "#FFFFFF" :background "#FF3B1D" :weight bold)))
      ('operator '(" OP "      . (:foreground "#101214" :background "#EAECEF" :weight bold)))
      (_         '(" EMACS "   . (:foreground "#101214" :background "#EAECEF" :weight bold))))))

(defun marathon-mode-line-render ()
  "Render active or dimmed inactive mode-line."
  (if (mode-line-window-selected-p)
      (let* ((spec (marathon--evil-spec))
             (badge-face (cdr spec))
             (vc (when vc-mode
                   (propertize (format " %s " (string-trim (substring-no-properties vc-mode)))
                               'face '(:foreground "#EAECEF" :background "#22272E" :weight bold)))))
        (list
         (propertize (car spec) 'face badge-face)
         (or vc "")
         (propertize (format " %%b%s " (if (buffer-modified-p) " [+]" ""))
                     'face '(:foreground "#101214" :background "#EAECEF" :weight bold))
         'mode-line-format-right-align
         (propertize (format " %s " (upcase (format-mode-line mode-name)))
                     'face '(:foreground "#EAECEF" :background "#181B20"))
         (propertize " %l:%c // %p " 'face badge-face)))
    ;; Inactive window: clean, dimmed
    (list " %b " 'mode-line-format-right-align " %l:%c ")))

(setq-default mode-line-format '((:eval (marathon-mode-line-render))))

;; ========================================================================== ;;
;; ==                     BUILT-IN FUZZY & WHICH-KEY                       == ;;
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

;; ========================================================================== ;;
;; ==                  1. CODE -> COMPILE -> EDIT -> REPEAT                == ;;
;; ========================================================================== ;;

;; Fast project grep via ripgrep when available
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

;; Dired (cross-platform)
(use-package dired
  :ensure nil
  :defer t
  :custom
  (dired-dwim-target t)
  (dired-kill-when-opening-new-dired-buffer t)
  (dired-listing-switches
   (if (eq system-type 'windows-nt)
       "-alh"
     "-alh --group-directories-first"))
  :hook
  (dired-mode . dired-hide-details-mode))

;; ========================================================================== ;;
;; ==              2. DOCUMENTS, ORG, AGENDA, CAPTURE & CALENDAR           == ;;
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

;; Desktop notifications for Org Agenda appointments (lazy & safe)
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
;; ==                        EVIL & KEYBINDINGS                            == ;;
;; ========================================================================== ;;

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(use-package magit
  :ensure t
  :commands (magit-status magit-dispatch magit-file-dispatch))

(use-package org-modern
  :ensure t)

(with-eval-after-load 'org (global-org-modern-mode))

(use-package evil
  :ensure t
  :init
  (setq evil-want-integration t
        evil-want-keybinding t
        evil-want-C-u-scroll t
        evil-undo-system 'undo-redo
        evil-respect-visual-line-mode t)
  :config
  (evil-mode 1)
  (evil-set-leader '(normal visual motion) (kbd "SPC"))

  ;; Parent directory jump
  (evil-define-key 'normal 'global (kbd "-") #'dired-jump)

  ;; Compile -> Check -> Edit -> Repeat
  (evil-define-key 'normal 'global
    (kbd "<leader>cc") #'project-compile
    (kbd "<leader>cC") #'compile
    (kbd "<leader>cr") #'recompile
    (kbd "<leader>ck") #'kill-compilation
    (kbd "]e")         #'next-error
    (kbd "[e")         #'previous-error
    (kbd "<leader>xx") #'first-error)
    ;; Git
(evil-define-key 'normal 'global
    (kbd "<leader>gm") #'magit-status)

  ;; Buffers
  (evil-define-key 'normal 'global
    (kbd "<leader>bb") #'switch-to-buffer
    (kbd "<leader>bc") #'kill-current-buffer)

  ;; Find (built-in project.el, recentf, occur, imenu)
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
    "SPC o" "Org & Calendar"
    "SPC s" "Spell"
    "SPC u" "UI"
    "SPC x" "Errors"))

(use-package rust-ts-mode
  :ensure nil
  :mode "\\.rs\\'"
  :hook (rust-ts-mode . (lambda ()
                          (setq-local compile-command "cargo build"))))

;;; init.el ends here
