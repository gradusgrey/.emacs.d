;;; early-init.el -*- lexical-binding: t -*-
;; Runs before the package system and before the first frame exists.
;; Nothing here may require a package.

;; GC: no collections during startup, restore a sane ceiling afterwards.
(setq gc-cons-threshold most-positive-fixnum)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 50 1024 1024))))

;; init.el calls `package-initialize' itself.
(setq package-enable-at-startup nil)

;; Silence the missing lexical-binding cookie warning for files that lack one (e.g.,
;; packages).
(with-eval-after-load 'warnings
  (add-to-list 'warning-suppress-types '(files missing-lexbind-cookie)))

;; Frame parameters apply to the initial frame and every later frame
;; (emacsclient -c included). The face-level font setup is `my/apply-fonts'
;; in config.org, which must stay after the theme.
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
(push '(font . "iMWritingMono Nerd Font Mono-18") default-frame-alist)
