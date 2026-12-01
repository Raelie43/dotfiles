;;; post-init.el --- Optional deferred apps (IRC, Terminal, Mail, RSS) -*- lexical-binding: t; -*-

;; Transparent .gpg auto-decrypt/encrypt (recipient stays in gitignored files)
(setq epa-file-select-keys nil
      epg-pinentry-mode 'loopback
      auth-sources '("~/.authinfo.gpg"))

(defun marathon-load-secrets ()
  "Load gitignored encrypted secrets on demand."
  (let ((secrets (expand-file-name "secrets.el.gpg" user-emacs-directory)))
    (when (file-exists-p secrets)
      (load secrets nil 'nomessage))))

;; Circe (IRC)
(use-package circe
  :ensure t
  :commands (circe)
  :custom
  (circe-reduce-lurker-spam t)
  (circe-format-say "{nick:-12s} | {body}")
  :config
  (marathon-load-secrets))

;; mu4e (Email)
(use-package mu4e
  :ensure nil
  :commands (mu4e mu4e-compose-new)
  :custom
  (mu4e-change-filenames-when-moving t)
  (mu4e-update-interval (* 10 60))
  (mu4e-get-mail-command "mbsync -a")
  :config
  (marathon-load-secrets))

;; Ghostel (Terminal)
(use-package ghostel
  :ensure t
  :commands (ghostel))

;; Elfeed (RSS)
(use-package elfeed
  :ensure t
  :commands (elfeed)
  :custom
  (elfeed-db-directory (expand-file-name "elfeed" user-emacs-directory))
  (elfeed-feeds
   '(("https://planet.emacslife.com/atom.xml" emacs)
     ("https://lwn.net/headlines/rss" linux))))

;; ========================================================================== ;;
;; ==                            APP KEYBINDINGS                           == ;;
;; ========================================================================== ;;

(with-eval-after-load 'evil
  (evil-define-key 'normal 'global
    (kbd "<leader>ac") #'circe
    (kbd "<leader>ag") #'ghostel
    (kbd "<leader>am") #'mu4e
    (kbd "<leader>ae") #'elfeed)

  (which-key-add-key-based-replacements
    "SPC a" "+Apps"))

;;; post-init.el ends here
