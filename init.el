;;; -*- buffer-read-only: t; lexical-binding: t; -*-
;;; init.el
;; Phase 1: package manager. Archives and `package-initialize' must precede every use-package form.
(require 'package)
(require 'use-package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))
(package-initialize)
(defvar use-package-verbose t)

(use-package package
  :ensure t
  :custom
  (package-vc-register-as-project nil)
  (use-package-always-ensure t)
)

;;; Code:
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(calendar-today-invisible-hook nil)
 '(calendar-today-visible-hook nil)
 '(custom-safe-themes
	 '("dfcd2b13f10da4e5e26eb1281611e43a134d4400b06661445e7cbb183c47d2ec"
		 "fd22a3aac273624858a4184079b7134fb4e97104d1627cb2b488821be765ff17"
		 "fffef514346b2a43900e1c7ea2bc7d84cbdd4aa66c1b51946aade4b8d343b55a"
		 "088cd6f894494ac3d4ff67b794467c2aa1e3713453805b93a8bcb2d72a0d1b53"
		 "87fa3605a6501f9b90d337ed4d832213155e3a2e36a512984f83e847102a42f4"
		 "0ad7f1c71fd0289f7549f0454c9b12005eddf9b76b7ead32a24d9cb1d16cbcbd"
		 "1ed5c8b7478d505a358f578c00b58b430dde379b856fbcb60ed8d345fc95594e" default))
 '(doc-view-continuous t)
 '(package-selected-packages
	 '(alert cdlatex claude-code-ide comment-dwim-2 company copilot define-word
					 doom-modeline doom-themes elfeed elfeed-notifier elfeed-org emojify
					 exec-path-from-shell ghostel git-gutter git-gutter-fringe inheritenv
					 json-mode lean4-mode magit marginalia markdown-mode mixed-pitch move-text
					 multiple-cursors mw-thesaurus nerd-icons nerd-icons-completion nyan-mode
					 orderless org org-cdlatex org-journal org-modern
					 org-pomodoro org-remark org-roam org-super-agenda pdf-tools
					 persistent-scratch rainbow-mode tex treesit-auto vertico vertico-directory
					 writeroom-mode yasnippet zotxt))
 '(package-vc-selected-packages
	 '((claude-code-ide :url "https://github.com/manzaltu/claude-code-ide.el")
		 (monet :url "https://github.com/stevemolitor/monet")
		 (claude-code :url "https://github.com/stevemolitor/claude-code.el")
		 (elfeed-notifier :vc-backend Git :url
											"https://github.com/flocks/elfeed-notifier.git")
		 (lean4-mode :url "https://github.com/leanprover-community/lean4-mode.git")))
 '(tetris-x-colors
	 [[229 192 123] [97 175 239] [209 154 102] [224 108 117] [152 195 121] [198 120 221]
		[86 182 194]]))

(org-babel-load-file (concat user-emacs-directory "config.org"))
;;; .emacs ends here
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
