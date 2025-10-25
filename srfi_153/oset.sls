;; -*- mode: scheme; coding: utf-8 -*-
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT

(define-record-type (oset make-oset oset?)
  (fields comparator list))

(define (oset-contains? oset element)
  (let loop ((listt (oset-list oset)))
    (display listt)
    (cond
      [(null? listt) #f]
      [(=? (oset-comparator oset) (car listt) element) #t]
      [else (loop (cdr listt))])))

; make-oset

;; vim: set filetype=scheme fileformat=unix nowrap spell spelllang=en,cdenglish01:
