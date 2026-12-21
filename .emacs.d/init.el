;;; init.el -*- lexical-binding: t; -*-
;; Requires Emacs 29 or newer.

(setq inhibit-startup-screen t
      initial-scratch-message nil
      initial-buffer-choice (expand-file-name "~/")
      ring-bell-function 'ignore
      show-paren-delay 0
      scroll-step 1
      scroll-conservatively 10000
      auto-save-default t
      make-backup-files nil
      create-lockfiles nil
      display-line-numbers-type 'relative
      read-process-output-max (* 1024 1024))

(setq-default indent-tabs-mode nil
              tab-width 4)

(column-number-mode 1)
(show-paren-mode 1)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; Keep settings written by Customize separate.
(setq custom-file
      (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror 'nomessage)

;; the laptop gets the retro look, the desktop keeps gruber-darker
(defvar my/laptop-p (string-prefix-p "t480" (system-name)))

(load (expand-file-name "packages.el" user-emacs-directory)
      nil 'nomessage)
(setq dired-listing-switches "-alh --group-directories-first")
(load (expand-file-name "format.el" user-emacs-directory) nil (quote nomessage))

;; small quality of life stuff, all built in
(save-place-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(global-auto-revert-mode 1)
(electric-pair-mode 1)

;; after savehist, which remembers light or dark
(when my/laptop-p
  (load (expand-file-name "retro.el" user-emacs-directory) nil 'nomessage))
