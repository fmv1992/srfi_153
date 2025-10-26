;; -*- mode: scheme; coding: utf-8 -*-
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT

(define (hello whom)
  "This is hello's docstring.

  @strong{interface} (interface):

  "
  (string-append "Hello " whom "!"))
