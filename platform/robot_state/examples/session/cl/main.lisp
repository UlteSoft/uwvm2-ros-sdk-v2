(in-package :wros-guest)

(defun complete (operation)
  (loop for status = (funcall operation) until (/= status 11) finally (return status)))

(assert (zerop (complete (lambda () (connect 3985133563 8192)))))
(unwind-protect
    (progn (assert (zerop (complete #'poll)))
           (assert (plusp (size)))
           (assert (= (byte-at 0) 87))
           (assert (= (read 0 0 0) 2d0)))
  (assert (zerop (complete #'disconnect))))
(assert (zerop (size)))
