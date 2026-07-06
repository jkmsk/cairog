(use-modules (srfi srfi-64)
             (system foreign)
             (cairog))

(test-begin "cairog-types")

;; -- Opaque pointer wrappers -----------------------------------------------

(test-assert "make-cairo wraps a pointer and cairo? recognizes it"
  (let ((c (make-cairo (make-pointer 42))))
    (and (cairo? c)
         (= (pointer-address (cairo-pointer c)) 42))))

(test-assert "make-surface wraps a pointer and surface? recognizes it"
  (let ((s (make-surface (make-pointer 43))))
    (and (surface? s)
         (= (pointer-address (surface-pointer s)) 43))))

(test-assert "cairo and surface wrappers are distinct record types"
  (let ((c (make-cairo (make-pointer 1)))
        (s (make-surface (make-pointer 1))))
    (and (not (surface? c))
         (not (cairo? s)))))

;; -- cairo_status_t ---------------------------------------------------------

(test-equal "cairo-status->int converts a known symbol"
  0 (cairo-status->int 'success))

(test-equal "int->cairo-status converts a known value"
  'last-status (int->cairo-status 45))

(test-error "cairo-status->int rejects an unknown symbol"
  #t (cairo-status->int 'not-a-status))

(test-error "int->cairo-status rejects an unknown value"
  #t (int->cairo-status 999))

;; -- cairo_format_t --------------------------------------------------------

(test-equal "cairo-format->int handles the negative INVALID value"
  -1 (cairo-format->int 'invalid))

(test-equal "int->cairo-format converts a known value"
  'argb32 (int->cairo-format 0))

;; -- cairo_operator_t ------------------------------------------------------

(test-equal "cairo-operator->int converts a known symbol"
  0 (cairo-operator->int 'clear))

(test-equal "int->cairo-operator converts the last known value"
  'hsl-luminosity (int->cairo-operator 28))

(test-error "enum families do not mix: 'success is not a valid operator"
  #t (cairo-operator->int 'success))

(test-end "cairog-types")
