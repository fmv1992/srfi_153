;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (srfi-153)
  (export hello oset make-oset oset-contains?)
  (import (rnrs (6)) (srfi :128) (srfi :64))
  (include "hello.sls")
  (include "oset.sls"))
