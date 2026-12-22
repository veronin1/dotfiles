;;; packages.el -*- lexical-binding: t; -*-

(require 'package)

(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))


(require 'use-package)

(setq use-package-always-ensure t
      use-package-always-defer t
      use-package-verbose nil)

;; Theme (the laptop uses retro.el instead)
(use-package gruber-darker-theme
  :if (not my/laptop-p)
  :demand t
  :config
  (load-theme 'gruber-darker t))

;; Utilities
(use-package esup
  :commands esup
  :init
  (setq esup-depth 0
        esup-user-init-file
        (expand-file-name "init.el" user-emacs-directory)))

(use-package magit
  :bind ("C-x g" . magit-status))

(use-package which-key
  :demand t
  :config
  (which-key-mode 1)
  (which-key-add-key-based-replacements "C-c d" "discord"))

(use-package elcord
  :bind ("C-c d t" . elcord-mode))

;; Notes
(use-package org-roam
  :commands (org-roam-node-find
             org-roam-node-insert
             org-roam-capture
             org-roam-buffer-toggle)
  :init
  (setq org-roam-directory (expand-file-name "~/org-roam/"))
  :config
  (make-directory org-roam-directory t)
  (org-roam-db-autosync-mode 1))

;; PDFs, with continuous scrolling
(use-package pdf-tools
  :init
  (pdf-loader-install)
  :hook (pdf-view-mode . pdf-view-roll-minor-mode))

;; Completion and diagnostics
(use-package company
  :hook (prog-mode . company-mode)
  :config
  (setq company-idle-delay 0.2
        company-minimum-prefix-length 1))

(use-package flycheck
  :hook (prog-mode . (lambda () (unless (eq major-mode 'lisp-interaction-mode) (flycheck-mode 1)))))

;; Language servers
(use-package lsp-mode
  :commands (lsp lsp-deferred)
  :hook ((c-mode . lsp-deferred)
         (c++-mode . lsp-deferred)
         (c-ts-mode . lsp-deferred)
         (c++-ts-mode . lsp-deferred)
         (rust-mode . lsp-deferred))
  :init
  (setq lsp-prefer-flymake nil
        lsp-rust-server 'rust-analyzer
        lsp-log-io nil
        lsp-idle-delay 0.5
        lsp-enable-symbol-highlighting nil
        lsp-headerline-breadcrumb-enable nil))

(use-package lsp-ui
  :hook (lsp-mode . lsp-ui-mode)
  :init
  (setq lsp-ui-doc-enable t
        lsp-ui-doc-position 'at-point
        lsp-ui-sideline-enable t))

(use-package quickrun
  :bind ("C-c C-r" . quickrun))


;; Python
(use-package blacken
  :hook ((python-mode . blacken-mode)
         (python-ts-mode . blacken-mode)))

(use-package lsp-pyright
  :hook ((python-mode . my/python-lsp)
         (python-ts-mode . my/python-lsp))
  :init
  (defun my/python-lsp ()
    "Load the Pyright client before starting Python LSP."
    (require 'lsp-pyright)
    (lsp-deferred)))

;; Rust
(use-package rust-mode
  :mode "\\.rs\\'"
  :init
  (setq rust-format-on-save t))
