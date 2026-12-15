;;; init.el --- Marathon Emacs 30+ (C/C++ & Org Config) -*- lexical-binding: t; -*-

;; ========================================================================== ;;
;; ==                 1. CORE, PERFORMANCE & OS PARITY                     == ;;
;; ========================================================================== ;;

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file) (load custom-file 'noerror))

(set-charset-priority 'unicode)
(prefer-coding-system 'utf-8)
(setq default-buffer-file-coding-system 'utf-8)

(defun marathon--setup-font (&optional frame)
  "Apply the first available Nerd Font to FRAME."
  (with-selected-frame (or frame (selected-frame))
    (when (display-graphic-p)
      (let* ((height (if (eq system-type 'windows-nt) 130 140))
             (font (seq-find
                    (lambda (f) (find-font (font-spec :name f)))
                    '("JetBrainsMono Nerd Font" "JetBrainsMono NF"
                      "IosevkaTerm NF" "Iosevka NF" "Consolas" "Monospace"))))
        (when font
          (set-face-attribute 'default frame :family font :height height))))))

(add-hook 'after-make-frame-functions #'marathon--setup-font)
(marathon--setup-font)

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
 display-line-numbers-type 'relative
 display-line-numbers-width-start t
 window-divider-default-places t
 window-divider-default-right-width 1
 window-divider-default-bottom-width 1)

(when (eq system-type 'windows-nt)
  (setq w32-pipe-read-delay 0
        w32-pipe-buffer-size (* 64 1024)
        w32-get-true-file-attributes nil
        w32-use-native-image-API t
        explicit-shell-file-name (or (executable-find "pwsh") "powershell.exe")
        ls-lisp-dirs-first t))

(dolist (mode '(global-hl-line-mode electric-pair-mode recentf-mode
                savehist-mode save-place-mode global-auto-revert-mode
                global-so-long-mode window-divider-mode))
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

;; Tip: Move your `deftheme marathon` block into `~/.emacs.d/marathon-theme.el`
;; and load it with `(load-theme 'marathon t)` to keep init.el focused.
(load-theme 'marathon t)

(defconst marathon--ml-badges
  `((normal   . (,(propertize "▌ NORMAL "  'face 'marathon-ml-normal)  . marathon-ml-normal))
    (insert   . (,(propertize "▌ INSERT "  'face 'marathon-ml-insert)  . marathon-ml-insert))
    (visual   . (,(propertize "▌ VISUAL "  'face 'marathon-ml-visual)  . marathon-ml-visual))
    (replace  . (,(propertize "▌ REPLACE " 'face 'marathon-ml-replace) . marathon-ml-replace))
    (operator . (,(propertize "▌ OP "      'face 'marathon-ml-other)   . marathon-ml-other))
    (motion   . (,(propertize "▌ MOTION "  'face 'marathon-ml-other)   . marathon-ml-other))
    (emacs    . (,(propertize "▌ EMACS "   'face 'marathon-ml-other)   . marathon-ml-other))))

(defconst marathon--ml-rec-str    (propertize " ● REC "   'face 'marathon-ml-rec))
(defconst marathon--ml-mod-str    (propertize "[MOD] "    'face 'marathon-ml-mod))
(defconst marathon--ml-ro-str     (propertize "[RO] "     'face 'marathon-ml-ro))
(defconst marathon--ml-narrow-str (propertize "[NARROW] " 'face 'marathon-ml-narrow))
(defconst marathon--ml-buf-str    (propertize " %b "      'face 'marathon-ml-buf))
(defconst marathon--ml-size-str   (propertize " %I "      'face 'marathon-ml-size))
(defconst marathon--ml-lsp-str    (propertize " LSP "     'face 'marathon-ml-lsp))
(defconst marathon--ml-ok-str     (propertize " SYS:OK "  'face 'marathon-ml-ok))

(defvar-local marathon--ml-flymake-cache "")
(defvar-local marathon--ml-lsp-cache "")
(defvar-local marathon--ml-vc-cache "")
(defvar-local marathon--ml-mode-cache "")

(defun marathon--ml-update-flymake (&rest _)
  (setq marathon--ml-flymake-cache
        (if (bound-and-true-p flymake-mode)
            (let ((err 0) (wrn 0))
              (dolist (d (flymake-diagnostics))
                (pcase (flymake-diagnostic-type d)
                  (:error   (setq err (1+ err)))
                  (:warning (setq wrn (1+ wrn)))))
              (cond
               ((> err 0) (propertize (format " E:%d W:%d " err wrn) 'face 'marathon-ml-err))
               ((> wrn 0) (propertize (format " W:%d " wrn) 'face 'marathon-ml-wrn))
               (t marathon--ml-ok-str)))
          "")))

(defun marathon--ml-update-lsp (&rest _)
  (setq marathon--ml-lsp-cache
        (if (and (fboundp 'eglot-managed-p) (eglot-managed-p)) marathon--ml-lsp-str "")))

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
(with-eval-after-load 'eglot (add-hook 'eglot-managed-mode-hook #'marathon--ml-update-lsp))
(with-eval-after-load 'flymake
  (add-hook 'flymake-mode-hook #'marathon--ml-update-flymake)
  (advice-add 'flymake--handle-report :after #'marathon--ml-update-flymake))

(defun marathon-mode-line-render ()
  "O(1) HUD mode-line renderer."
  (if (mode-line-window-selected-p)
      (let* ((state (if (bound-and-true-p evil-mode) evil-state 'emacs))
             (entry (or (assq state marathon--ml-badges) (assq 'emacs marathon--ml-badges))))
        (list
         (cadr entry)
         (if defining-kbd-macro marathon--ml-rec-str "")
         marathon--ml-vc-cache
         marathon--ml-buf-str
         (if (buffer-modified-p) marathon--ml-mod-str "")
         (if buffer-read-only marathon--ml-ro-str "")
         (if (buffer-narrowed-p) marathon--ml-narrow-str "")
         'mode-line-format-right-align
         marathon--ml-lsp-cache
         marathon--ml-flymake-cache
         marathon--ml-mode-cache
         marathon--ml-size-str
         (propertize " %l:%c // %p " 'face (cddr entry))))
    (list
     (propertize " ░ %b " 'face 'marathon-ml-inactive)
     'mode-line-format-right-align
     (propertize " %l:%c " 'face 'marathon-ml-inactive))))

(setq-default mode-line-format '((:eval (marathon-mode-line-render))))

;; ========================================================================== ;;
;; ==             4. COMPLETION & WHICH-KEY                                == ;;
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
   '((file (styles partial-completion))
     (eglot (styles orderless))
     (eglot-capf (styles orderless)))))

(use-package vertico
  :demand t
  :custom
  (vertico-count 10)
  (vertico-cycle t)
  :bind (:map vertico-map
              ("C-n" . vertico-next)
              ("C-p" . vertico-previous)
              ("C-j" . vertico-next)
              ("C-k" . vertico-previous))
  :config (vertico-mode 1))

(use-package marginalia
  :demand t
  :config (marginalia-mode 1))

(use-package consult
  :commands (consult-buffer consult-ripgrep consult-line consult-imenu consult-flymake consult-recent-file)
  :custom (consult-narrow-key "<"))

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
              ("RET"   . corfu-insert)
              ("C-y"   . corfu-insert))
  :config
  (global-corfu-mode 1)
  (corfu-history-mode 1)
  (corfu-popupinfo-mode 1))

(use-package cape
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev 90)
  (add-hook 'completion-at-point-functions #'cape-elisp-block 90)
  (add-hook 'completion-at-point-functions #'cape-file 90)
  :config
  (advice-add 'eglot-completion-at-point :around #'cape-wrap-buster))

;; ========================================================================== ;;
;; ==           5. C/C++ SYSTEMS WORKFLOW & TOOLS                          == ;;
;; ========================================================================== ;;

(when (executable-find "rg")
  (setq xref-search-program 'ripgrep))

(use-package compile
  :ensure nil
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

(use-package flymake
  :ensure nil
  :custom (flymake-show-diagnostics-at-end-of-line nil))

(use-package eldoc
  :ensure nil
  :custom
  (eldoc-idle-delay 0.2)
  (eldoc-documentation-strategy 'eldoc-documentation-compose-eagerly)
  (eldoc-echo-area-use-multiline-p nil))

(use-package eldoc-box
  :commands (eldoc-box-help-at-point)
  :custom
  (eldoc-box-clear-with-C-g t)
  (eldoc-box-max-pixel-width 650)
  (eldoc-box-max-pixel-height 450))

(use-package eglot
  :ensure nil
  :custom
  (eglot-autoshutdown t)
  (eglot-sync-connect nil)
  (eglot-send-changes-idle-time 0.2)
  (eglot-events-buffer-config '(:size 0 :format full))
  (eglot-extend-to-xref t)
  :config
  (fset #'jsonrpc--log-event #'ignore))

(use-package dired
  :ensure nil
  :custom
  (dired-dwim-target t)
  (dired-kill-when-opening-new-dired-buffer t)
  (dired-listing-switches (if (eq system-type 'windows-nt) "-alh" "-alh --group-directories-first"))
  :hook (dired-mode . dired-hide-details-mode))

(use-package magit
  :commands (magit-status magit-dispatch magit-file-dispatch))

;; Tree-sitter: C & C++ only
(setq treesit-font-lock-level 4
      major-mode-remap-alist '((c-mode . c-ts-mode)
                               (c++-mode . c++-ts-mode)))

(with-eval-after-load 'treesit
  (dolist (grammar '((c   "https://github.com/tree-sitter/tree-sitter-c")
                     (cpp "https://github.com/tree-sitter/tree-sitter-cpp")))
    (add-to-list 'treesit-language-source-alist grammar)))

(use-package c-ts-mode
  :ensure nil
  :mode "\\.[ch]\\'"
  :custom
  (c-ts-mode-indent-style 'k&r)
  (c-ts-mode-indent-offset 4)
  :hook
  ((c-ts-mode c++-ts-mode) . eglot-ensure))

;; ========================================================================== ;;
;; ==             6. ORG, AGENDA, CALENDAR & WRITING                       == ;;
;; ========================================================================== ;;

(defconst marathon-org-dir (expand-file-name "~/orgfiles/"))

(use-package org
  :ensure nil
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
  :commands (calendar)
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

;; ========================================================================== ;;
;; ==                     7. EVIL & KEYBINDINGS                            == ;;
;; ========================================================================== ;;

(use-package evil
  :demand t
  :init
  (setq evil-want-integration t
        evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-want-Y-yank-to-eol t
        evil-split-window-below t
        evil-vsplit-window-right t
        evil-undo-system 'undo-redo
        evil-search-module 'evil-search
        evil-respect-visual-line-mode t)
  :config
  (evil-mode 1)
  (evil-set-leader '(normal visual motion) (kbd "SPC"))

  (define-key evil-insert-state-map (kbd "C-n") nil)
  (define-key evil-insert-state-map (kbd "C-p") nil)
  (define-key evil-insert-state-map (kbd "C-SPC") #'completion-at-point)

  (evil-define-key 'normal 'global
    (kbd "-")  #'dired-jump
    (kbd "K")  #'eldoc-box-help-at-point
    (kbd "]e") #'next-error
    (kbd "[e") #'previous-error
    (kbd "]d") #'flymake-goto-next-error
    (kbd "[d") #'flymake-goto-prev-error)

  (let ((leader-maps
         '(("<leader>SPC" . execute-extended-command)
           ("<leader>."   . find-file)
           ("<leader>,"   . consult-buffer)
           ("<leader>`"   . evil-switch-to-windows-last-buffer)
           ;; Buffers
           ("<leader>bb"  . consult-buffer)
           ("<leader>bc"  . kill-current-buffer)
           ;; Compile
           ("<leader>cc"  . project-compile)
           ("<leader>cC"  . compile)
           ("<leader>cr"  . recompile)
           ("<leader>ck"  . kill-compilation)
           ("<leader>xx"  . first-error)
           ;; LSP
           ("<leader>la"  . eglot-code-actions)
           ("<leader>lr"  . eglot-rename)
           ("<leader>lf"  . eglot-format)
           ("<leader>ld"  . consult-flymake)
           ;; Find
           ("<leader>ff"  . project-find-file)
           ("<leader>fg"  . consult-ripgrep)
           ("<leader>fr"  . consult-recent-file)
           ("<leader>fi"  . consult-imenu)
           ("<leader>fl"  . consult-line)
           ;; Git
           ("<leader>gm"  . magit-status)
           ;; Windows
           ("<leader>wv"  . split-window-right)
           ("<leader>ws"  . split-window-below)
           ("<leader>wd"  . delete-window)
           ("<leader>wo"  . delete-other-windows)
           ("<leader>w="  . balance-windows)
           ("<leader>wh"  . evil-window-left)
           ("<leader>wj"  . evil-window-down)
           ("<leader>wk"  . evil-window-up)
           ("<leader>wl"  . evil-window-right)
           ;; Help
           ("<leader>hk"  . describe-key)
           ("<leader>hf"  . describe-function)
           ("<leader>hv"  . describe-variable)
           ("<leader>hm"  . describe-mode)
           ("<leader>hi"  . info)
           ("<leader>hb"  . describe-bindings)
           ;; Org & Calendar
           ("<leader>oa"  . org-agenda)
           ("<leader>oc"  . org-capture)
           ("<leader>ol"  . org-store-link)
           ("<leader>oe"  . org-export-dispatch)
           ("<leader>oC"  . calendar)
           ;; UI & Quit
           ("<leader>uz"  . marathon-toggle-zen)
           ("<leader>ss"  . flyspell-mode)
           ("<leader>qq"  . save-buffers-kill-terminal))))
    (dolist (bind leader-maps)
      (evil-define-key '(normal motion) 'global (kbd (car bind)) (cdr bind))))

  (evil-define-key '(normal motion) 'global
    (kbd "<leader>fe") (lambda () (interactive) (find-file user-init-file))
    (kbd "<leader>fR") (lambda () (interactive) (load-file user-init-file)))

  (which-key-add-key-based-replacements
    "SPC b" "Buffers"  "SPC c" "Compile"  "SPC f" "Find"
    "SPC g" "Git"      "SPC h" "Help"     "SPC l" "LSP"
    "SPC o" "Org"      "SPC q" "Quit"     "SPC s" "Spell"
    "SPC u" "UI"       "SPC w" "Windows"  "SPC x" "Errors"))

(use-package evil-collection
  :after evil
  :demand t
  :custom
  (evil-collection-key-blacklist '("SPC"))
  (evil-collection-setup-minibuffer nil)
  :config (evil-collection-init))

(use-package evil-surround
  :after evil
  :demand t
  :config (global-evil-surround-mode 1))

(use-package evil-commentary
  :after evil
  :demand t
  :config (evil-commentary-mode 1))

(use-package avy
  :commands (avy-goto-char-timer avy-goto-line)
  :custom
  (avy-background t)
  (avy-style 'at-full)
  (avy-timeout-seconds 0.3)
  :init
  (with-eval-after-load 'evil
    (evil-define-key '(normal visual motion) 'global
      (kbd "gs") #'avy-goto-char-timer
      (kbd "gl") #'avy-goto-line)))

(use-package embark
  :commands (embark-act embark-dwim embark-bindings)
  :init (setq prefix-help-command #'embark-prefix-help-command)
  :bind (("C-." . embark-act)
         ("C-;" . embark-dwim)
         ("C-h B" . embark-bindings)))

(use-package circe
  :commands (circe circe-network-connect))

(use-package ghostel
  :commands (ghostel))

;;; init.el ends here
