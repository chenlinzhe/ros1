;; Auto-generated. Do not edit!


(when (boundp 'demo1_action::AddInts)
  (if (not (find-package "DEMO1_ACTION"))
    (make-package "DEMO1_ACTION"))
  (shadow 'AddInts (find-package "DEMO1_ACTION")))
(unless (find-package "DEMO1_ACTION::ADDINTS")
  (make-package "DEMO1_ACTION::ADDINTS"))

(in-package "ROS")
;;//! \htmlinclude AddInts.msg.html


(defclass demo1_action::AddInts
  :super ros::object
  :slots (_a _b ))

(defmethod demo1_action::AddInts
  (:init
   (&key
    ((:a __a) 0)
    ((:b __b) 0)
    )
   (send-super :init)
   (setq _a (round __a))
   (setq _b (round __b))
   self)
  (:a
   (&optional __a)
   (if __a (setq _a __a)) _a)
  (:b
   (&optional __b)
   (if __b (setq _b __b)) _b)
  (:serialization-length
   ()
   (+
    ;; int32 _a
    4
    ;; int32 _b
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _a
       (write-long _a s)
     ;; int32 _b
       (write-long _b s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _a
     (setq _a (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _b
     (setq _b (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get demo1_action::AddInts :md5sum-) "ef8322123148e475e3e93a1f609b2f70")
(setf (get demo1_action::AddInts :datatype-) "demo1_action/AddInts")
(setf (get demo1_action::AddInts :definition-)
      "# AddInts.msg

int32 a
int32 b

")



(provide :demo1_action/AddInts "ef8322123148e475e3e93a1f609b2f70")


