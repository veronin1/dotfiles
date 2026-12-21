;;; retro.el -*- lexical-binding: t; -*-

;; Retro looks for the laptop.
;; C-c t switches the old gVim look between light and dark.
;; C-c T switches the clean SGI Indigo look on and off.

(add-to-list 'custom-theme-load-path
             (expand-file-name "themes/" user-emacs-directory))

;; savehist keeps these between sessions
(defvar my/retro-theme 'retro-dark)
(defvar my/retro-gvim-theme 'retro-dark
  "The gVim theme that C-c T goes back to.")
(add-to-list 'savehist-additional-variables 'my/retro-theme)
(add-to-list 'savehist-additional-variables 'my/retro-gvim-theme)

(defvar my/default-mode-line (default-value 'mode-line-format))

;; plain status line: file name on the left, line,column and position on the right
(defvar my/gvim-mode-line
  '(" %b"
    (:eval (cond (buffer-read-only " [RO]")
                 ((and buffer-file-name (buffer-modified-p)) " [+]")))
    (:eval (propertize " " 'display '(space :align-to (- right 18))))
    "%l,%c      %p"))

(defun my/retro-font (family size)
  "Use FAMILY at SIZE pixels, or keep the current font if it isn't installed."
  (when (find-font (font-spec :family family))
    (let ((font (format "%s:pixelsize=%d" family size)))
      (setf (alist-get 'font default-frame-alist) font)
      (set-frame-font font nil t))))

(defun my/retro-apply (theme)
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme theme t)
  (setq my/retro-theme theme)
  (if (eq theme 'retro-indigo)
      (progn
        (setq-default mode-line-format my/default-mode-line)
        ;; plain "Terminus" gets stuck at 12px in Emacs, the TTF doesn't
        (my/retro-font "Terminus (TTF)" 18))
    (setq my/retro-gvim-theme theme)
    (setq-default mode-line-format my/gvim-mode-line)
    (my/retro-font "Fixedsys Excelsior" 24))
  (force-mode-line-update t))

(defun my/retro-toggle ()
  "Switch the gVim look between light and dark."
  (interactive)
  (my/retro-apply (if (eq my/retro-theme 'retro-dark) 'retro-light 'retro-dark)))

(defun my/retro-indigo ()
  "Switch between the clean SGI Indigo look and the gVim look."
  (interactive)
  (my/retro-apply (if (eq my/retro-theme 'retro-indigo)
                      my/retro-gvim-theme
                    'retro-indigo)))

(global-set-key (kbd "C-c t") #'my/retro-toggle)
(global-set-key (kbd "C-c T") #'my/retro-indigo)
(my/retro-apply my/retro-theme)

(blink-cursor-mode -1)

;; colour numbers and escapes in C and C++ like vim does
(defun my/retro-c-colours ()
  (font-lock-add-keywords
   nil
   '(("\\_<[0-9][0-9a-zA-Z.]*\\_>" . 'font-lock-number-face)
     ("\\\\[abfnrtv0\\\\'\"]" 0 'font-lock-escape-face prepend))))

(add-hook 'c-mode-common-hook #'my/retro-c-colours)
