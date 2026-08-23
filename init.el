(setq inhibit-startup-message t)    ; hide the startup message
(scroll-bar-mode -1)    ; hide scrollbar
(tool-bar-mode -1)      ; hide tooolbar
(tooltip-mode -1)       ; disable tooltips
(menu-bar-mode -1)      ; disable menue bar
(set-fringe-mode 10)    ;add space to screen edges
(setq visible-bell t)   ; show warning icon instead of sound
(global-display-line-numbers-mode 1) ; show line numbers
(setq  display-line-numbers-type 'relative) ; display relative line numbers
(column-number-mode) ; display line numbers
(recentf-mode 1) ; show recent files with recentf-open-files
(setq global-auto-revert-non-file-buffers t) ; so dired updates buffer on file system change
;; Make esc quit command prompts instead of ctrl+g
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)

(visual-line-mode) ; wrap lines

;; Set auto files locations
(setq backup-directory-alist '( ("." . "~/.emacs.d/backups") ) )
(setq auto-save-file-name-transforms '( (".*" "~/.emacs.d/autosaves/" t) ) )
;; create save directories
(make-directory "~/.emacs.d/autosaves/" t)
(make-directory "~/.emacs.d/backups/" t)

;; init package sources
(require 'package)
(setq package-archives '(
("melpa" . "https://melpa.org/packages/")
("org"  . "https://orgmode.org/elpa/")
("elpa" . "https://elpa.gnu.org/packages/")
))

;; Packages

(package-initialize)
(unless package-archive-contents
(package-refresh-contents))

;;init use-package
(unless (package-installed-p 'use-package)
(package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)
(use-package command-log-mode)


; packge for command auto complete
(use-package ivy)
(ivy-mode 1)

;enable which-key-mode to get avalible cmd options
(use-package which-key)
(setq which-key-idle-delay 0.5)

(use-package htmlize
  :ensure t)

(use-package standard-themes
  :ensure t
  :config
  (load-theme 'standard-dark t)
)

(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)
