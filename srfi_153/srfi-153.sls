;; -*- mode: scheme; coding: utf-8 -*-
#!r6rs
(library (srfi-153)
         (export hello oset make-oset)
         (import (rnrs (6)) (only (chezscheme) include)) ; not (rnrs include)
         (include "hello.sls") ; plain forms (no #!r6rs)
  (include "oset.sls")
         )
