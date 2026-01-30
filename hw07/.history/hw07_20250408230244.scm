(define (square n) (* n n))

(define (pow base exp) (cond 
                        ((= exp 1) base)
                        ((= exp 2) (square base))
                        ((even? exp) (square (pow base (/ exp 2))))
                        (else (* base (square (pow base (/ (- exp 1) 2)))))))

(define (repeatedly-cube n x)
  (if (zero? n)
      x
      (let ((y x) (n (- n 1)))
        (repeatedly-cube n x)
        (* y y y))))

(define (cddr s) (cdr (cdr s)))

(define (cadr s) 'YOUR-CODE-HERE)

(define (caddr s) 'YOUR-CODE-HERE)
