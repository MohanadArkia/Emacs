; -*- lexical-binding: t; -*-
(setq inhibit-startup-screen t)

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)

(global-display-line-numbers-mode)

; sudo pacman -S ttf-cascadia-code
(add-to-list 'default-frame-alist `(font . "Cascadia Code-15"))
 
(fido-mode 1)
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq-default tab-width 4)
(setq-default indent-tabs-mode t)

(add-to-list 'load-path "~/.config/emacs/themes")
(add-to-list 'custom-theme-load-path "~/.config/emacs/themes")

(setq custom-safe-themes t)
(load-theme 'base16-da-one-black t)

;; --- multiple cursors config ---
(require 'multiple-cursors)
(global-set-key (kbd "C-c m s") 'mc/edit-lines)
(global-set-key (kbd "C-c m n") 'mc/mark-next-like-this)
(global-set-key (kbd "C-c m p") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c m a") 'mc/mark-all-like-this)

; Enable function signature in C (Clang is required to be installed on the system)
(add-hook 'c-mode-hook #'eglot-ensure)
;(setq eldoc-echo-area-use-multiline-p t)


; java script
(use-package frontside-javascript
  :ensure t
  :config
  (frontside-javascript))

; prettier formatter
; sudo pacman -S prettier
(use-package prettier-js
  :ensure t
  :hook ((js-mode . prettier-js-mode)
         (js-ts-mode . prettier-js-mode)
         (typescript-ts-mode . prettier-js-mode)
         (tsx-ts-mode . prettier-js-mode)))

; prettier keybind
(global-set-key (kbd "C-c p") #'prettier-js-prettify)
