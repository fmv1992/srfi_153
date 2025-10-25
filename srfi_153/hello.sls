;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (srfi-153 hello)
         (export hello)
         (import (rnrs (6)))
         (define (hello whom)
           (string-append "Hello " whom "!")))
