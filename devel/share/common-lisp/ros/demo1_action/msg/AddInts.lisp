; Auto-generated. Do not edit!


(cl:in-package demo1_action-msg)


;//! \htmlinclude AddInts.msg.html

(cl:defclass <AddInts> (roslisp-msg-protocol:ros-message)
  ((a
    :reader a
    :initarg :a
    :type cl:integer
    :initform 0)
   (b
    :reader b
    :initarg :b
    :type cl:integer
    :initform 0))
)

(cl:defclass AddInts (<AddInts>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <AddInts>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'AddInts)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name demo1_action-msg:<AddInts> is deprecated: use demo1_action-msg:AddInts instead.")))

(cl:ensure-generic-function 'a-val :lambda-list '(m))
(cl:defmethod a-val ((m <AddInts>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader demo1_action-msg:a-val is deprecated.  Use demo1_action-msg:a instead.")
  (a m))

(cl:ensure-generic-function 'b-val :lambda-list '(m))
(cl:defmethod b-val ((m <AddInts>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader demo1_action-msg:b-val is deprecated.  Use demo1_action-msg:b instead.")
  (b m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <AddInts>) ostream)
  "Serializes a message object of type '<AddInts>"
  (cl:let* ((signed (cl:slot-value msg 'a)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'b)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <AddInts>) istream)
  "Deserializes a message object of type '<AddInts>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'a) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'b) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<AddInts>)))
  "Returns string type for a message object of type '<AddInts>"
  "demo1_action/AddInts")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'AddInts)))
  "Returns string type for a message object of type 'AddInts"
  "demo1_action/AddInts")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<AddInts>)))
  "Returns md5sum for a message object of type '<AddInts>"
  "ef8322123148e475e3e93a1f609b2f70")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'AddInts)))
  "Returns md5sum for a message object of type 'AddInts"
  "ef8322123148e475e3e93a1f609b2f70")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<AddInts>)))
  "Returns full string definition for message of type '<AddInts>"
  (cl:format cl:nil "# AddInts.msg~%~%int32 a~%int32 b~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'AddInts)))
  "Returns full string definition for message of type 'AddInts"
  (cl:format cl:nil "# AddInts.msg~%~%int32 a~%int32 b~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <AddInts>))
  (cl:+ 0
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <AddInts>))
  "Converts a ROS message object to a list"
  (cl:list 'AddInts
    (cl:cons ':a (a msg))
    (cl:cons ':b (b msg))
))
