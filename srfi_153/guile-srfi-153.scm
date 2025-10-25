
;; This is only for Documentá (Guile modules). Your real library stays R6RS.
(define-module (srfi-153)
  ;; SRFIs you use in the library/tests
  #:use-module (srfi srfi-9)     ;; define-record-type
  #:use-module (srfi srfi-64)    ;; test framework (harmless to import)
  #:use-module (srfi srfi-128))  ;; comparators (if used by oset)

;; Pull in your implementation pieces. They’re plain Scheme (no #!r6rs),
;; so `include` works under Guile modules too.
(include "hello.sls")
(include "oset.sls")
