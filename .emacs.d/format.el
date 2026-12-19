;;; format.el -*- lexical-binding: t; -*-

;; run clang-format on the whole buffer, only replace it if clang-format worked
(defun my/clang-format ()
  (interactive)
  (let ((file (or buffer-file-name "x.c"))
        (out (generate-new-buffer " *clang-format*")))
    (unwind-protect
        (when (zerop (call-process-region (point-min) (point-max) "clang-format"
                                          nil out nil
                                          (concat "--assume-filename=" file)))
          (replace-buffer-contents out))
      (kill-buffer out))))

;; format c/c++ files when saving
(defun my/clang-format-on-save ()
  (add-hook 'before-save-hook #'my/clang-format nil t))

(dolist (hook '(c-mode-hook c++-mode-hook c-ts-mode-hook c++-ts-mode-hook))
  (add-hook hook #'my/clang-format-on-save))
