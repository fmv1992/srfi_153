;; -*- mode: scheme; coding: utf-8 -*-
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT
#!r6rs

(library (srfi-153)
  (export hello)
  (import (rnrs))

(define (hello whom)
  (string-append "Hello " whom "!")))
