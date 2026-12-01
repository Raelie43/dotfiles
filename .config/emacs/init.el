;;; init.el --- Marathon Emacs 31+ Configuration -*- lexical-binding: t; -*-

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
 split-width-threshold 100
 split-height-threshold nil
 confirm-kill-processes nil
 scroll-margin 4
 scroll-conservatively 101
 redisplay-skip-fontification-on-input t)

;; Windows PowerShell support (matches pwsh in init.lua)
(when (eq system-type 'windows-nt)
  (setq explicit-shell-file-name "pwsh"
        shell-file-name "pwsh"))

;; Built-in minor modes
(global-hl-line-mode 1)
(electric-pair-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(global-completion-preview-mode 1) ; Built-in lightweight inline completion (Emacs 30+)

;; Sharp 1px window dividers
(setq window-divider-default-places t
      window-divider-default-right-width 1
      window-divider-default-bottom-width 1)
(window-divider-mode 1)

;; Hide fringe indicators for a cleaner look
(set-fringe-mode 4)

;; ========================================================================== ;;
;; ==                       MARATHON HIGH-CONTRAST UI                      == ;;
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
    (white   . "#FFFFFF")))

(defun marathon-color (name)
  (alist-get name marathon-palette))

(defun apply-marathon-theme ()
  "Apply the Marathon high-contrast palette to core, syntax, and UI faces."
  (let ((bg      (marathon-color 'bg))
        (bg-alt  (marathon-color 'bg-alt))
        (surface (marathon-color 'surface))
        (border  (marathon-color 'border))
        (fg      (marathon-color 'fg))
        (muted   (marathon-color 'muted))
        (volt    (marathon-color 'volt))
        (signal  (marathon-color 'signal))
        (cyan    (marathon-color 'cyan))
        (amber   (marathon-color 'amber))
        (white   (marathon-color 'white)))
    (custom-set-faces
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

     ;; Mode-line & Tab-bar
     `(mode-line ((t (:foreground ,bg :background ,fg :weight bold :box nil))))
     `(mode-line-inactive ((t (:foreground ,muted :background ,bg-alt :box nil))))
     `(tab-bar ((t (:background ,bg-alt :foreground ,muted))))
     `(tab-bar-tab ((t (:background ,volt :foreground ,bg :weight bold))))
     `(tab-bar-tab-inactive ((t (:background ,bg-alt :foreground ,muted))))

     ;; Completion / Icomplete (matches fzf-lua Volt selection bar)
     `(completions-common-part ((t (:foreground ,cyan :weight bold))))
     `(icomplete-selected-match ((t (:foreground ,bg :background ,volt :weight bold))))
     `(icomplete-first-match ((t (:foreground ,cyan :weight bold))))

     ;; Syntax (Restrained, high-legibility)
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
     `(dired-flagged ((t (:foreground ,white :background ,signal :weight bold)))))))

(apply-marathon-theme)

;; ========================================================================== ;;
;; ==                     MARATHON TELEMETRY MODE-LINE                     == ;;
;; ========================================================================== ;;

(defun marathon-evil-badge ()
  "Return a high-contrast mode badge reflecting the current Evil state."
  (let* ((state (if (bound-and-true-p evil-mode) evil-state 'emacs))
         (spec (pcase state
                 ('normal   (cons " NORMAL "  `(:foreground "#101214" :background "#C8FF00" :weight bold)))
                 ('insert   (cons " INSERT "  `(:foreground "#101214" :background "#00E5FF" :weight bold)))
                 ('visual   (cons " VISUAL "  `(:foreground "#101214" :background "#FFD600" :weight bold)))
                 ('replace  (cons " REPLACE " `(:foreground "#FFFFFF" :background "#FF3B1D" :weight bold)))
                 ('operator (cons " OP "      `(:foreground "#101214" :background "#EAECEF" :weight bold)))
                 (_         (cons " EMACS "   `(:foreground "#101214" :background "#EAECEF" :weight bold))))))
    (propertize (car spec) 'face (cdr spec))))

(defun marathon-vc-info ()
  "Return uppercase Git branch info if in a VC-tracked buffer."
  (when vc-mode
    (propertize (format " %s " (string-trim (substring-no-properties vc-mode)))
                'face '(:foreground "#EAECEF" :background "#22272E" :weight bold))))

(setq-default
 mode-line-format
 '((:eval (marathon-evil-badge))
   (:eval (or (marathon-vc-info) ""))
   (:eval (propertize (format " %s%s " (buffer-name) (if (buffer-modified-p) " [+]" ""))
                      'face '(:foreground "#101214" :background "#EAECEF" :weight bold)))
   mode-line-format-right-align ; Built-in right alignment (Emacs 30+)
   (:eval (propertize (format " %s " (upcase (format-mode-line mode-name)))
                      'face '(:foreground "#EAECEF" :background "#181B20")))
   (:eval (propertize (format " %l:%c // %p " )
                      'face (get-text-property 0 'face (marathon-evil-badge))))))

;; ========================================================================== ;;
;; ==                     BUILT-IN FUZZY & WHICH-KEY                       == ;;
;; ========================================================================== ;;

;; Built-in vertical fuzzy completion (replaces fzf-lua)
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

;; Built-in which-key (replaces mini.clue)
(setq which-key-idle-delay 0.4
      which-key-separator " -> "
      which-key-prefix-prefix "+")
(which-key-mode 1)

;; ========================================================================== ;;
;; ==                  COMPILE -> CHECK -> EDIT -> REPEAT                  == ;;
;; ========================================================================== ;;

(require 'compile)
(require 'ansi-color)

(setq compilation-scroll-output 'first-error
      compilation-always-kill t
      compilation-ask-about-save nil
      compilation-auto-jump-to-first-error nil
      next-error-message-highlight t)

;; Render ANSI colors in compilation buffers
(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)

;; Auto-close compilation window if build succeeds with 0 warnings/errors (optional: comment out to keep open)
(setq compilation-finish-functions
      (list (lambda (buf str)
              (when (and (string-match "finished" str)
                         (not (with-current-buffer buf
                                (save-excursion
                                  (goto-char (point-min))
                                  (re-search-forward "warning\\|error" nil t)))))
                (message "Build succeeded cleanly.")))))

;; ========================================================================== ;;
;; ==                      DIRED, ORG, WRITING & ZEN                       == ;;
;; ========================================================================== ;;

;; Dired (Oil.nvim style: press '-' to jump to parent, C-x C-q for editable buffer)
(setq dired-listing-switches "-alh --group-directories-first"
      dired-dwim-target t
      dired-kill-when-opening-new-dired-buffer t)
(add-hook 'dired-mode-hook #'dired-hide-details-mode)

;; Org-mode (matches ~/orgfiles/ setup)
(setq org-agenda-files '("~/orgfiles/")
      org-default-notes-file "~/orgfiles/refile.org"
      org-startup-indented t
      org-hide-emphasis-markers t)

;; Aspell (built-in ispell + flyspell)
(setq ispell-program-name "aspell"
      ispell-dictionary "en_GB"
      ispell-extra-args '("--sug-mode=ultra" "--lang=en_GB"))

;; Teach compile-mode to jump to LanguageTool's "Line X, column Y" output
(with-eval-after-load 'compile
  (add-to-list 'compilation-error-regexp-alist-alist
               '(languagetool
                 "^[0-9]+\\.) Line \\([0-9]+\\), column \\([0-9]+\\)"
                 nil 1 2 1))
  (add-to-list 'compilation-error-regexp-alist 'languagetool))

;; Writing configuration (Markdown / Text / Org)
(defun marathon-writing-setup ()
  (visual-line-mode 1)
  (flyspell-mode 1)
  (when buffer-file-name
    ;; Swap "languagetool" for "java -jar /path/to/languagetool-commandline.jar"
    ;; if your system doesn't provide a languagetool wrapper binary.
    (setq-local compile-command
                (format "languagetool -l en-GB %s"
                        (shell-quote-argument (file-name-nondirectory buffer-file-name))))))

(add-hook 'text-mode-hook #'marathon-writing-setup)

;; Built-in Zen Mode toggle (replaces zen-mode.nvim)
(defvar-local marathon-zen-enabled nil)
(defun marathon-toggle-zen ()
  "Center the current buffer at ~60% width using window margins."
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
(package-refresh-contents)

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

  ;; Leader key: Space
  (evil-set-leader '(normal visual motion) (kbd "SPC"))

  ;; Oil-style parent directory jump
  (evil-define-key 'normal 'global (kbd "-") #'dired-jump)

  ;; System clipboard (gy / gp)
  (evil-define-key '(normal visual) 'global (kbd "gy") (kbd "\"+y"))
  (evil-define-key '(normal visual) 'global (kbd "gp") (kbd "\"+p"))

  ;; Compile -> Check -> Edit -> Repeat (<leader>c and [e / ]e)
  (evil-define-key 'normal 'global
    (kbd "<leader>cc") #'compile
    (kbd "<leader>cr") #'recompile
    (kbd "<leader>ck") #'kill-compilation
    (kbd "]e")         #'next-error
    (kbd "[e")         #'previous-error
    (kbd "<leader>xx") #'first-error)

  ;; Buffers (<leader>b)
  (evil-define-key 'normal 'global
    (kbd "<leader>bc") #'kill-current-buffer
    (kbd "<leader>bb") #'switch-to-buffer)

  ;; Find (<leader>f) - Built-in project.el, recentf, occur
  (evil-define-key 'normal 'global
    (kbd "<leader>ff") #'project-find-file
    (kbd "<leader>fg") #'project-find-regexp
    (kbd "<leader>fb") #'switch-to-buffer
    (kbd "<leader>fr") #'recentf-open
    (kbd "<leader>fl") #'occur)

  ;; Org (<leader>o)
  (evil-define-key 'normal 'global
    (kbd "<leader>oa") #'org-agenda
    (kbd "<leader>oc") #'org-capture)

  ;; Terminal (<leader>t) - Built-in Eshell
  (evil-define-key 'normal 'global
    (kbd "<leader>tt") #'project-eshell
    (kbd "<leader>ts") #'eshell)

  ;; UI & Writing (<leader>u / <leader>s)
  (evil-define-key 'normal 'global
    (kbd "<leader>uz") #'marathon-toggle-zen
    (kbd "<leader>ss") #'flyspell-mode)

  ;; Which-key group labels
  (which-key-add-key-based-replacements
    "SPC b" "Buffers"
    "SPC c" "Compile"
    "SPC f" "Find"
    "SPC o" "Org"
    "SPC s" "Spell"
    "SPC t" "Terminal"
    "SPC u" "UI"
    "SPC x" "Errors"))


;; Load optional user apps/extras if present
(let ((post-init (expand-file-name "post-init.el" user-emacs-directory)))
  (when (file-exists-p post-init)
    (load post-init nil 'nomessage)))

;;; init.el ends here
