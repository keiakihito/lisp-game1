;; game field representation
(defparameter *nodes* 
  '((living-room (you are in the living room. a wizard is snoring loudly on the couch.))
    (garden (you are in the garden. there is a well in the garden.))
    (attic (you are in the attic. there is a giant welding torch in the corner.))
   )
)

(defparameter *edges* 
  '((living-room (garden west door)(attic upstairs ladder))
    (garden (living-room east door))
    (attic (living-room downstairs ladder))
   )
)

;; Render field
(defun describe-location (location nodes)
  (cadr (assoc location nodes))
)

