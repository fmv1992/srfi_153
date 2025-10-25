;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (srfi-153)
         (export hello) ; re-exports imported binding
         (import (rnrs (6))
                 (srfi-153 hello) ; provides hello
;         (srfi-153 private oset)
                 ))
