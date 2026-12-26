;;; -*- lexical-binding: t; -*-
(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")))

(package-initialize)

(load-file "~/.config/emacs/config.el")

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("6e14d67edb9336686b4824223320cc7fa5e88fdf15fc030bd6c92ebaca9db963"
	 "661f3ff21fd9adc9facde2b11cbdeef5f1f2d482e98a456b11922bf55653ceac"
	 default))
 '(package-selected-packages '(frontside-javascript multiple-cursors prettier)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
