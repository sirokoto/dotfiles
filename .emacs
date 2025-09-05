(setq custom-file "~/.emacs.custom")
(add-to-list 'package-archives '("MELPA" . "https://melpa.org/packages/") t)
(package-initialize)
(add-to-list 'load-path "~/.emacs.local/")
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(show-paren-mode 1)
(global-font-lock-mode 1)

(require 'package)
(require 'smex)
(require 'ido-completing-read+)
(require 'company)
(require 'move-text)
(require 'lsp-mode)

(setq lsp-keymap-prefix "c-l")
(setq inhibit-startup-message t)
(setq initial-scratch-message "")
(setq dired-kill-when-opening-new-dired-buffer t)
(setq help-window-select t)

(set-face-attribute 'default nil :font "Mononoki Nerd Font" :height 150)
(ido-mode 1)
(ido-everywhere 1)
(ido-ubiquitous-mode 1)
(global-company-mode)

(add-hook 'python-mode-hook #'lsp)

(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "C-c C-C M-x") 'execute-extended-command)
(global-set-key (kbd "M-p") 'move-text-up)
(global-set-key (kbd "M-n") 'move-text-down)
(global-set-key (kbd "C-d") 'duplicate-line)

(use-package lsp-mode
  :hook (
	 (c-mode . lsp)
	 (c++-mode . lsp)
	 (python-mode . lsp)
	 (lsp-mode . lsp-enable-which-key-integration))
  :commands lsp)

(with-eval-after-load 'lsp-mode
  (add-hook 'lsp-mode-hook #'lsp-enable-which-key-integration))

(load-file custom-file)
