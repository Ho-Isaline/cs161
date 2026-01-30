(define (curry-cook formals body) (if (null? (cdr formals)) 
                                    `(lambda ,formals ,body)
                                    `(lambda (,(car formals)) ,(curry-cook (cdr formals) body))))

(define (curry-consume curry args) (cond 
                                    ((null? args) curry)
                                    (else (curry-consume (curry (car args)) (cdr args)))))

(define-macro (switch expr options)
  (switch-to-cond (list 'switch expr options)))

(define (switch-to-cond switch-expr)
  (cons 'cond
        (map (lambda (option)
               (cons `(equal? ,(car (cdr switch-expr)) ,(cdr (cdr switch-expr))) (cdr option)))
             (car (cdr (cdr switch-expr))))))
