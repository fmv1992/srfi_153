;; Guile-only veneer so Documentá can load an R6RS library.
(define-module (guile-srfi-153)
  #:export (hello
            oset make-oset
            oset-contains?)
  ;; SRFI-9 is used by our compatibility layer below
  #:use-module (srfi srfi-9))

;; ---- R6RS define-record-type compatibility for this module only ----
;; Translate the R6RS form (define-record-type (name ctor pred) (fields f1 f2))
;; into SRFI-9's shape for Guile. Adjust only the cases you actually use.
(define-syntax r6rs->srfi9-record
  (syntax-rules (fields)
    ((_ (name ctor pred) (fields f1 f2))
     (begin
       (define-record-type name
         (ctor f1 f2)
         pred
         (f1 f1)
         (f2 f2))))
    ((_ (name ctor pred) (fields f1))
     (begin
       (define-record-type name
         (ctor f1)
         pred
         (f1 f1))))))

;; Include your sources, rewriting the specific record form you use.
;; Easiest: re-declare the record here using the macro with the same
;; field names your R6RS file uses, *then* include the rest verbatim.
(r6rs->srfi9-record (oset make-oset oset?) (fields comparator list))

;; Now bring in the rest of the implementation (plain Scheme forms).
(include-from-path "srfi_153/hello.sls")
(include-from-path "srfi_153/oset.sls")
