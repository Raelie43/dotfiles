;; -*- epa-file-encrypt-to: ("your-gpg-key-id-or-email") -*-

(require 'auth-source)

;; Email / mu4e contexts
(setq user-mail-address "you@example.com"
      user-full-name "Your Name"
      smtpmail-smtp-server "smtp.example.com"
      smtpmail-smtp-service 587
      smtpmail-stream-type 'starttls)

;; Circe networks (pulls password automatically from ~/.authinfo.gpg)
(setq circe-network-options
      `(("Libera Chat"
         :tls t
         :nick "your-nick"
         :sasl-username "your-nick"
         :sasl-password ,(lambda (&rest _)
                           (auth-source-pick-first-password
                            :host "irc.libera.chat"
                            :user "your-nick"))
         :channels ("#emacs"))))
