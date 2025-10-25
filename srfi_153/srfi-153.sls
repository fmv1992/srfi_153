;; -*- mode: scheme; coding: utf-8 -*-
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT

(library (srfi-153)
         (export hello)
         (import (rnrs (6)) (rnrs include (6)))
         (include "hello.sls"))

(define-record-type oset)

;; vim: set filetype=scheme fileformat=unix nowrap spell spelllang=en,cdenglish01:
