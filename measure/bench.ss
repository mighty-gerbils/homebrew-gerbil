;;; Calls through the first-class checked entry of interface extension methods.
(import :std/io)
(export main)

(interface Probe (value (x : :fixnum)) => :fixnum)

;; A small body and a larger one.
(definterface-extension-method Probe (twice self (x : :fixnum)) => :fixnum
  (fx* 2 (self.value x)))
(definterface-extension-method Probe (mix self (x : :fixnum) (y : :fixnum)) => :fixnum
  (let lp ((i 0) (acc (self.value x)))
    (if (fx< i 4)
      (lp (fx+ i 1) (fxand (fx+ acc (fx* i y) (if (fx= 0 (fxmodulo i 3)) 7 (fx- y i))) #xffff))
      (fxand acc #xffff))))

(defstruct ProbeImpl ())
(defmethod {value ProbeImpl}
  (lambda (self (x : :fixnum)) (fx+ x 1))
  interface: Probe)

(def *twice* #f)
(def *mix* #f)
(def *u16* #f)

(def (bench name n thunk)
  (let lp ((k 0) (best #f))
    (if (fx< k 5)
      (let* ((t0 (##current-time-point))
             (_ (thunk n))
             (dt (- (##current-time-point) t0)))
        (lp (fx+ k 1) (if (or (not best) (< dt best)) dt best)))
      (displayln name ": " (/ (round (* 1e10 (/ best n))) 10.) " ns/call (best of 5, " n " calls)"))))

(def (main . args)
  (set! *twice* Probe-twice)
  (set! *mix* Probe-mix)
  (set! *u16* BufferedReader-read-u16)
  (let ((p (Probe (ProbeImpl)))
        (n 20000000))
    (bench "checked twice (first-class)" n
           (lambda (n) (let lp ((i 0) (acc 0))
                         (if (fx< i n) (lp (fx+ i 1) (fxand (fx+ acc (*twice* p i)) #xffffff)) acc))))
    (bench "checked mix (first-class)" n
           (lambda (n) (let lp ((i 0) (acc 0))
                         (if (fx< i n) (lp (fx+ i 1) (fxand (fx+ acc (*mix* p i 3)) #xffffff)) acc))))
    (bench "checked twice (direct macro)" n
           (lambda (n) (let lp ((i 0) (acc 0))
                         (if (fx< i n) (lp (fx+ i 1) (fxand (fx+ acc (Probe-twice p i)) #xffffff)) acc))))
    (let* ((bytes (make-u8vector 2000000 7))
           (m (quotient (u8vector-length bytes) 2)))
      (bench "checked BufferedReader-read-u16 (first-class)" m
             (lambda (m)
               (let (r (open-buffered-reader bytes))
                 (let lp ((i 0) (acc 0))
                   (if (fx< i m) (lp (fx+ i 1) (fxand (fx+ acc (*u16* r)) #xffffff)) acc))))))))
