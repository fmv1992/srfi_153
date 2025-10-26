;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (srfi-153)
  (export hello)
  (import (rnrs (6)) (srfi :128) (srfi :64))

  (define (hello whom)
    (string-append "Hello " whom "!")))
