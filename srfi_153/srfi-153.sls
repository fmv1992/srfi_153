;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs

;;; Commentary:

#| This module defines procedures to retrieve data from Guile Scheme
libraries (e.g. the names and attributes of their Scheme modules and
the objects these modules export). This data is then passed to
template procedures to render API documentation in different
formats. See, for example, the templates used to work with the
@url{https://www.gnu.org/software/texinfo/, Texinfo format}:
@ref{documenta_templates_stexi, (documenta templates stexi)}. |#

(library (srfi-153)
         (export
          hello
          oset
          make-oset
; list-oset
; list-oset/ordered
; oset
; oset-accumulate
; oset-adjoin
; oset-adjoin/replace
; oset-any
; oset-catenate
          oset-contains?
; oset-delete
; oset-delete-all
; oset-difference
; oset-disjoint
; oset-element-comparator
; oset-element-predecessor
; oset-element-successor
; oset-empty
; oset-every
; oset-filter
; oset-find
; oset-fold
; oset-fold/reverse
; oset-for-each
; oset-intersection
; oset-list
; oset-map
; oset-map/monotone
; oset-max-element
; oset-member
; oset-min-element
; oset/ordered
; oset-partition
; oset-pop
; oset-pop/reverse
; oset-range
; oset-remove
; osets
; oset-size
; oset-split
; oset-unfold
; oset-unfold/ordered
; oset-union
; oset-xor
; set
; sets
          )
         (import (rnrs (6)) (only (chezscheme) include) (srfi :128) (srfi :64)) ; not (rnrs include)
         (include "hello.sls") ; plain forms (no #!r6rs)
         (include "oset.sls"))
