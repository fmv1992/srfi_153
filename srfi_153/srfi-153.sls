;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (srfi-153)
  (export hello)
  (import (rnrs (6)) (srfi :128) (srfi :64))

  (define (hello whom)
    "This is hello's docstring."
    (string-append "Hello " whom "!")))
