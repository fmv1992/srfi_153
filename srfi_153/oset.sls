;; -*- mode: scheme; coding: utf-8 -*-
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT

(define-record-type (oset make-oset oset?)
  (fields comparator List))

(define (oset-contains? oset element)
  (let loop ((List (oset-List oset)))
    (cond
      ((null? List) #f)
      (((oset-comparator oset) (car List) element) #t)
      (else (loop (cdr List))))))

; make-oset

;; vim: set filetype=scheme fileformat=unix nowrap spell spelllang=en,cdenglish01:
