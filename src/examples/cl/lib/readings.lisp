(defun weighted-total (values weights)
  "Return the sum of samples multiplied by their corresponding weights."
  (assert (= (length values) (length weights)))
  (reduce #'+ (mapcar #'* values weights)))
