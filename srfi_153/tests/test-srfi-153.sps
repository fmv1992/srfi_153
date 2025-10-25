#!/usr/bin/env scheme-script
;; -*- mode: scheme; coding: utf-8 -*- !#
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT
#!r6rs

(import (rnrs (6)) (srfi :128) (srfi :64) (srfi-153))

(define creal (make-comparator real? = < (lambda (x) (exact (floor (abs x))))))

(define oset-001 (make-oset creal '(1 2)))

(test-begin "hello")
(test-equal "Hello World!" (hello "World"))
(test-end)

(test-begin "oset")
(test-assert #t)
(test-equal 1
            (begin
             1))

(test-begin "oset-contains?")
(test-assert (oset-contains? oset-001 1))
(test-assert (oset-contains? oset-001 2))

(test-expect-fail 1)
(test-assert (oset-contains? oset-001 3))

(test-equal 1
            (begin
             1))

(test-end)

(exit (if (zero? (test-runner-fail-count (test-runner-get))) 0 1))

;; ???: assert `(import (rnrs (6)) (srfi :153)` fails.
