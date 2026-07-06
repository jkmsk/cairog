;; -- Cairog ----------------------------------------------------------------
;;
;; Cairo binding for Guile - Type module
;; created by jkmsk <jkmsk@spinode.fr>, Copyright 2026
;;
;; --------------------------------------------------------------------------

(define-module (cairog types)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-9)
  #:use-module (system foreign)
  #:export (;; Opaque pointer wrappers
            make-cairo
            cairo?
            cairo-pointer
            make-surface
            surface?
            surface-pointer
            ;; cairo_status_t
            cairo-status->int
            int->cairo-status
            ;; cairo_format_t
            cairo-format->int
            int->cairo-format
            ;; cairo_operator_t
            cairo-operator->int
            int->cairo-operator))

;; -- Opaque pointer wrappers -----------------------------------------------
;;
;; Cairo objects are opaque C structs; only pointers to them are
;; passed around. Each wrapper holds a raw pointer and adds a
;; distinct Scheme type so callers cannot mix them up accidentally.

(define-record-type <cairo>
  (make-cairo pointer) cairo?
  (pointer cairo-pointer))

(define-record-type <surface>
  (make-surface pointer) surface?
  (pointer surface-pointer))

;; -- Enum helper -----------------------------------------------------------
;;
;; Defines NAME->int and int->NAME converters plus a private alist, from a
;; flat list of (label integer) pairs. Keeps enum families distinct: mixing
;; up a cairo-operator symbol where a cairo-status is expected raises an
;; error immediately instead of silently comparing equal integers.

(define-syntax define-cairo-enum
  (lambda (stx)
    (syntax-case stx ()
      ((_ name (label value) ...)
       (with-syntax
           ((alist-name (datum->syntax #'name
                          (symbol-append '% (syntax->datum #'name) '-alist)))
            (to-int     (datum->syntax #'name
                          (symbol-append (syntax->datum #'name) '->int)))
            (from-int   (datum->syntax #'name
                          (symbol-append 'int-> (syntax->datum #'name)))))
         #'(begin
             (define alist-name (list (cons 'label value) ...))

             (define (to-int sym)
               (or (assq-ref alist-name sym)
                   (error (symbol->string 'name) "unknown symbol:" sym)))

             (define (from-int n)
               (let ((found (find (lambda (p) (= (cdr p) n)) alist-name)))
                 (if found
                     (car found)
                     (error (symbol->string 'name) "unknown value:" n))))))))))

;; -- cairo_status_t --------------------------------------------------------

(define-cairo-enum cairo-status
  (success                         0)
  (no-memory                       1)
  (invalid-restore                 2)
  (invalid-pop-group               3)
  (no-current-point                4)
  (invalid-matrix                  5)
  (invalid-status                  6)
  (null-pointer                    7)
  (invalid-string                  8)
  (invalid-path-data               9)
  (read-error                     10)
  (write-error                    11)
  (surface-finished               12)
  (surface-type-mismatch          13)
  (pattern-type-mismatch          14)
  (invalid-content                15)
  (invalid-format                 16)
  (invalid-visual                 17)
  (file-not-found                 18)
  (invalid-dash                   19)
  (invalid-dsc-comment            20)
  (invalid-index                  21)
  (clip-not-representable         22)
  (temp-file-error                23)
  (invalid-stride                 24)
  (font-type-mismatch             25)
  (user-font-immutable            26)
  (user-font-error                27)
  (negative-count                 28)
  (invalid-clusters               29)
  (invalid-slant                  30)
  (invalid-weight                 31)
  (invalid-size                   32)
  (user-font-not-implemented      33)
  (device-type-mismatch           34)
  (device-error                   35)
  (invalid-mesh-construction      36)
  (device-finished                37)
  (jbig2-global-missing           38)
  (png-error                      39)
  (freetype-error                 40)
  (win32-gdi-error                41)
  (tag-error                      42)
  (dwrite-error                   43)
  (svg-font-error                 44)
  (last-status                    45))

;; -- cairo_format_t --------------------------------------------------------

(define-cairo-enum cairo-format
  (invalid    -1)
  (argb32      0)
  (rgb24       1)
  (a8          2)
  (a1          3)
  (rgb16-565   4)
  (rgb30       5)
  (rgb96f      6)
  (rgba128f    7))

;; -- cairo_operator_t ------------------------------------------------------

(define-cairo-enum cairo-operator
  (clear             0)
  (source            1)
  (over              2)
  (in                3)
  (out               4)
  (atop              5)
  (dest              6)
  (dest-over         7)
  (dest-in           8)
  (dest-out          9)
  (dest-atop        10)
  (xor              11)
  (add              12)
  (saturate         13)
  (multiply         14)
  (screen           15)
  (overlay          16)
  (darken           17)
  (lighten          18)
  (color-dodge      19)
  (color-burn       20)
  (hard-light       21)
  (soft-light       22)
  (difference       23)
  (exclusion        24)
  (hsl-hue          25)
  (hsl-saturation   26)
  (hsl-color        27)
  (hsl-luminosity   28))
