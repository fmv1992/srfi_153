;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (mini)
  (export hello
          ;; R6RS record API
          widget make-widget widget? widget-name widget-size)
  (import (rnrs (6)))

  ;; R6RS record definition
  (define-record-type (widget make-widget widget?)
    (fields
      (immutable name widget-name)
      (immutable size widget-size)))

  (define (hello whom)
    "Return a friendly greeting."
    (string-append "Hello " whom "!")))
