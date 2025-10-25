;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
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
