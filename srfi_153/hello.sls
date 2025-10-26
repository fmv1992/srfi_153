;;; Commentary:

#| This module defines procedures to retrieve data from Guile Scheme
libraries (e.g. the names and attributes of their Scheme modules and
the objects these modules export). This data is then passed to
template procedures to render API documentation in different
formats. See, for example, the templates used to work with the
@url{https://www.gnu.org/software/texinfo/, Texinfo format}:
@ref{documenta_templates_stexi, (documenta templates stexi)}. |#

;;; Code:

;; -*- mode: scheme; coding: utf-8 -*-
;; Copyright (c) 2025 Guy Q. Schemer
;; SPDX-License-Identifier: MIT

(define (hello whom)
  "hello"
  (string-append "Hello " whom "!!"))
