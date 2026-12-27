;;; vellum-theme.el --- Low-glare warm paper theme (Alabaster-style) -*- lexical-binding: t; -*-

(deftheme vellum
  "Low-glare warm linen paper theme with pure typographic Alabaster-style syntax.")

(let ((class '((class color) (min-colors 89)))
      ;; Low-Glare Linen Surfaces
      (bg         "#D6CCB8")
      (bg-nc      "#CFC4AE")
      (panel      "#CCC0AA")
      (bg-alt     "#C4B79F")
      (surface    "#B8AA90")
      (border     "#A3947A")
      (sel-bg     "#B2BEC7")
      (comment-bg "#CBC0A8")

      ;; Deep Warm Ink Neutrals
      (fg         "#1E1C19")
      (fg-bright  "#0F0E0C")
      (fg-dim     "#454038")
      (muted      "#5E574C")

      ;; UI & Diagnostic Accents
      (accent     "#14495C")
      (cyan       "#0A5461")
      (signal     "#961D16")
      (violet     "#492B73")
      (amber      "#7D4700")
      (olive      "#295021")
      (search-bg  "#CFAF65")

      ;; Pure Typographic 4-Category Syntax
      (syn-def    "#0F0E0C") ; Definitions (pure bold ink)
      (syn-str    "#264B21") ; Strings (deep forest)
      (syn-const  "#6E3C0A") ; Constants (burnt ochre)
      (syn-comm   "#5E574C") ; Comments (warm charcoal on comment-bg)

      ;; Diffs
      (diff-add    "#C0CEB5")
      (diff-change "#BAC8D1")
      (diff-delete "#D6BCBD"))

  (custom-theme-set-faces
   'vellum

   ;; Core UI
   `(default ((,class (:foreground ,fg :background ,bg))))
   `(cursor ((,class (:background ,signal))))
   `(fringe ((,class (:foreground ,muted :background ,bg))))
   `(vertical-border ((,class (:foreground ,border))))
   `(window-divider ((,class (:foreground ,border))))
   `(hl-line ((,class (:background ,bg-alt))))
   `(region ((,class (:background ,sel-bg))))
   `(secondary-selection ((,class (:background ,surface))))
   `(highlight ((,class (:background ,surface))))
   `(shadow ((,class (:foreground ,muted))))
   `(minibuffer-prompt ((,class (:foreground ,accent :weight bold))))
   `(link ((,class (:foreground ,accent :underline t))))
   `(error ((,class (:foreground ,signal :weight bold))))
   `(warning ((,class (:foreground ,amber :weight bold))))
   `(success ((,class (:foreground ,olive :weight bold))))

   ;; Line Numbers
   `(line-number ((,class (:foreground ,muted :background ,bg))))
   `(line-number-current-line ((,class (:foreground ,accent :background ,bg-alt :weight bold))))

   ;; Search & Matching
   `(isearch ((,class (:foreground ,fg-bright :background ,search-bg :weight bold))))
   `(lazy-highlight ((,class (:foreground ,fg-bright :background ,surface))))
   `(show-paren-match ((,class (:foreground ,fg-bright :background ,surface :weight bold :underline t))))
   `(show-paren-mismatch ((,class (:foreground ,bg :background ,signal :weight bold))))

   ;; Modeline & Headerline
   `(mode-line ((,class (:foreground ,fg :background ,panel :box (:line-width 1 :color ,border)))))
   `(mode-line-inactive ((,class (:foreground ,muted :background ,bg-alt :box (:line-width 1 :color ,border)))))
   `(header-line ((,class (:foreground ,fg-bright :background ,panel :weight bold))))

   ;; Pure Typographic Alabaster Syntax (Font-Lock)
   `(font-lock-comment-face ((,class (:foreground ,syn-comm :background ,comment-bg))))
   `(font-lock-comment-delimiter-face ((,class (:foreground ,syn-comm :background ,comment-bg))))
   `(font-lock-doc-face ((,class (:foreground ,syn-comm :background ,comment-bg))))
   `(font-lock-string-face ((,class (:foreground ,syn-str))))
   `(font-lock-constant-face ((,class (:foreground ,syn-const))))
   `(font-lock-number-face ((,class (:foreground ,syn-const))))
   `(font-lock-function-name-face ((,class (:foreground ,syn-def :weight bold))))
   `(font-lock-type-face ((,class (:foreground ,fg))))
   `(font-lock-keyword-face ((,class (:foreground ,fg))))
   `(font-lock-builtin-face ((,class (:foreground ,fg))))
   `(font-lock-variable-name-face ((,class (:foreground ,fg))))
   `(font-lock-preprocessor-face ((,class (:foreground ,fg))))
   `(font-lock-negation-char-face ((,class (:foreground ,fg))))
   `(font-lock-warning-face ((,class (:foreground ,amber :weight bold))))

   ;; Corfu / Completion
   `(corfu-default ((,class (:foreground ,fg :background ,panel))))
   `(corfu-current ((,class (:foreground ,bg :background ,accent :weight bold))))
   `(corfu-bar ((,class (:background ,border))))
   `(corfu-border ((,class (:background ,border))))
   `(completions-common-part ((,class (:foreground ,accent :weight bold))))

   ;; Org-mode
   `(org-level-1 ((,class (:foreground ,accent :weight bold))))
   `(org-level-2 ((,class (:foreground ,fg-bright :weight bold))))
   `(org-level-3 ((,class (:foreground ,syn-const :weight bold))))
   `(org-level-4 ((,class (:foreground ,olive :weight bold))))
   `(org-todo ((,class (:foreground ,bg :background ,signal :weight bold))))
   `(org-done ((,class (:foreground ,bg :background ,olive :weight bold))))
   `(org-date ((,class (:foreground ,accent))))
   `(org-tag ((,class (:foreground ,syn-const :weight bold))))
   `(org-code ((,class (:foreground ,syn-str :background ,bg-alt))))
   `(org-verbatim ((,class (:foreground ,accent :background ,bg-alt))))
   `(org-block ((,class (:background ,bg-nc))))
   `(org-block-begin-line ((,class (:foreground ,muted :background ,panel))))
   `(org-block-end-line ((,class (:foreground ,muted :background ,panel))))

   ;; Dired
   `(dired-directory ((,class (:foreground ,accent :weight bold))))
   `(dired-symlink ((,class (:foreground ,violet :slant italic))))
   `(dired-flagged ((,class (:foreground ,signal :weight bold))))
   `(dired-marked ((,class (:foreground ,olive :weight bold))))

   ;; Diff & Flymake / Eglot
   `(diff-added ((,class (:foreground ,syn-str :background ,diff-add))))
   `(diff-removed ((,class (:foreground ,signal :background ,diff-delete))))
   `(diff-changed ((,class (:background ,diff-change))))
   `(flymake-error ((,class (:underline (:style wave :color ,signal)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,amber)))))
   `(flymake-note ((,class (:underline (:style wave :color ,cyan)))))))

(provide-theme 'vellum)
;;; vellum-theme.el ends here
