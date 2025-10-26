;; Guile-facing shim so Documentá can scan a Guile module.
;; It re-exports the same binding(s) implemented in hello.sls (single source of truth).

(define-module (srfi-153)
  #:export (hello))

;; Load the raw implementation file via Guile's primitive loader.
;; This avoids (ice-9 include) and any R6RS imports in the shim.
(eval-when (expand load eval)
  (primitive-load-path "hello.sls")
  (primitive-load-path "oset.sls"))
