#!r6rs
(library (srfi-153)
         (export hello)
         (import (rnrs (6)) (rnrs include (6)) (srfi :128) (srfi :64))
         (include "hello.sls")
         (include "oset.sls"))
