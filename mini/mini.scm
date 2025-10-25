;; minimal Guile module for Documentá smoke test
(define-module (mini)
  #:use-module (srfi srfi-9)   ;; <-- add this
  #:export (hello
            <widget> make-widget widget?
            widget-name widget-size))

;; SRFI-9 record type
(define-record-type <widget>
  (make-widget name size)
  widget?
  (name widget-name)
  (size widget-size))

(define (hello whom)
  "Return a friendly greeting."
  (string-append "Hello " whom "!"))
