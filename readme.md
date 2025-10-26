# `srfi_153`

<https://srfi.schemers.org/srfi-153/srfi-153.html>

Implementation: <https://github.com/scheme-requests-for-implementation/srfi-153>.

One line summary.

Longer explanation 01.

Longer explanation 02.

## Testing

## Quality standards

*   <https://keepachangelog.com/en/1.0.0/>.

*   <https://semver.org/spec/v2.0.0.html>.

<!-- 

heck yes — here’s what was going on and how to make it reproducible every time.

# What broke

* Your code and SRFIs are **R6RS libraries**:

  * e.g. `(import (srfi :128))` lives in files like `srfi-128.guile.sls`.
  * Running Guile **with** `--r6rs` loads those fine (you proved it).

* **Documentá** doesn’t run Guile in `--r6rs` mode. Inside it, Guile loads things via the **Guile module system** with names like:

  * `(srfi srfi-128)` → expects a **Guile module**, typically in `srfi/srfi-128.scm` (or compiled).
  * It does **not** look for `srfi-128.guile.sls` nor understand `(srfi :128)` here.

* Result: Documentá tries `(resolve-interface '(srfi srfi-128))` and fails with:

  > no code for module (srfi srfi-128)

# What fixed it

1. **Point Guile at your code + vendored SRFIs**, same as your working CLI tests:

   ```
   GUILE_LOAD_PATH=".../srfi_153:.../srfi_153/.akku/lib"
   GUILE_LOAD_COMPILED_PATH=".../srfi_153/.akku/lib"
   ```

2. Give your R6RS library a **.scm alias** so Guile’s module resolver can find your own lib without `--r6rs`:

   ```
   ln -sf srfi-153.sls srfi_153/srfi-153.scm
   ```

3. Create a tiny **shim Guile module** that maps the Guile module name
   `(srfi srfi-128)` → the R6RS library `(srfi :128)`:

   ```scheme
   ;; srfi_153/.akku/lib/srfi/srfi-128.scm
   (define-module (srfi srfi-128))
   (eval-when (expand load eval)
     (module-use! (current-module)
                  (resolve-interface '(srfi :128))))
   ```

   (Do the same for other SRFIs you import, e.g. `srfi-64.scm` → `(srfi :64)`.)

This keeps your code pure R6RS while giving Documentá/Guile’s module loader a module it knows how to load that simply “re-exports” the R6RS library.

# Why the earlier symlink didn’t help

* Symlinking `:128.sls` didn’t solve lookup because Documentá’s resolver was asking for **module `(srfi srfi-128)`**, not a file literally named `:128.sls`.
* Guile module lookup wants paths like `srfi/srfi-128.scm` (module syntax), **not** `*.guile.sls` (R6RS syntax).

# Make it reproducible (drop-in Makefile)

Add this to your `makefile`:

```make
# --- Documentá --------------------------------------------------------------

ROOT := $(shell pwd)
DOC_OUT := $(ROOT)/doc/api
LIB_DIR := $(ROOT)/srfi_153
AKKU_LIB := $(LIB_DIR)/.akku/lib

# SRFIs your lib imports via R6RS but Documentá will resolve as Guile modules
NEEDED_SRFIS := 128 64

# Create Guile module shims that re-export R6RS SRFIs
$(AKKU_LIB)/srfi/srfi-%.scm:
	@mkdir -p "$(AKKU_LIB)/srfi"
	@printf '%s\n'                                               \
'(define-module (srfi srfi-$*))'                                 \
'(eval-when (expand load eval)'                                  \
'  (module-use! (current-module)'                                \
'               (resolve-interface '"'"'(srfi :$*)'"'"')))'       \
	| sed 's/\$$*/$*/g' | sed 's/\*//' | sed 's/\$*/$*/' > "$@"

# Ensure our R6RS library has a .scm alias for module resolver
$(LIB_DIR)/srfi-153.scm: $(LIB_DIR)/srfi-153.sls
	@ln -sf srfi-153.sls "$(LIB_DIR)/srfi-153.scm"

documenta: $(LIB_DIR)/srfi-153.scm $(NEEDED_SRFIS:%=$(AKKU_LIB)/srfi/srfi-%.scm)
	@mkdir -p "$(DOC_OUT)"
	@GUILE_LOAD_PATH="$(LIB_DIR):$(AKKU_LIB)" \
	 GUILE_LOAD_COMPILED_PATH="$(AKKU_LIB)" \
	 LANG="$${LANG:-C.UTF-8}" \
	 documenta api "$(LIB_DIR)/srfi-153.scm" --destination "$(DOC_OUT)"
	@echo "✓ API docs written to $(DOC_OUT)"
```

Usage:

```bash
make documenta
```

# Quick checklist

* ✅ Your library is pure **R6RS** (`srfi-153.sls`).
* ✅ Create `.scm` alias for Guile’s module resolver: `srfi-153.scm`.
* ✅ Export **Akku** SRFIs on `GUILE_LOAD_PATH` and `GUILE_LOAD_COMPILED_PATH`.
* ✅ Add **shims** for each SRFI `:NNN` you import so `(srfi srfi-NNN)` resolves.
* ✅ (Optional) `rm -rf ~/.cache/guile/ccache` after changing resolver setup.

That’s the whole story: two parallel worlds (R6RS vs Guile modules). Documentá lives in the Guile-module world, so we bridge it with tiny shims and keep your code blissfully R6RS.

 -->
