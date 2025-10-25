#!/usr/bin/env scheme-script
;; -*- mode: scheme; coding: utf-8 -*- !#
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT
#!r6rs

(import (rnrs (6)) (srfi :64) (srfi-153))

(test-begin "hello")
(test-equal "Hello World!" (hello "World"))
(test-end)

(test-begin "oset")
(test-equal 1
            (begin
             1))

(test-end)

(exit (if (zero? (test-runner-fail-count (test-runner-get))) 0 1))

;; ???: assert `(import (rnrs (6)) (srfi :153)` fails.
