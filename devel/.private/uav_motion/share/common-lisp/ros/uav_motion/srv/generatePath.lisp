; Auto-generated. Do not edit!


(cl:in-package uav_motion-srv)


;//! \htmlinclude generatePath-request.msg.html

(cl:defclass <generatePath-request> (roslisp-msg-protocol:ros-message)
  ((positions
    :reader positions
    :initarg :positions
    :type (cl:vector geometry_msgs-msg:Point)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Point :initial-element (cl:make-instance 'geometry_msgs-msg:Point)))
   (yaws
    :reader yaws
    :initarg :yaws
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass generatePath-request (<generatePath-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <generatePath-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'generatePath-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name uav_motion-srv:<generatePath-request> is deprecated: use uav_motion-srv:generatePath-request instead.")))

(cl:ensure-generic-function 'positions-val :lambda-list '(m))
(cl:defmethod positions-val ((m <generatePath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader uav_motion-srv:positions-val is deprecated.  Use uav_motion-srv:positions instead.")
  (positions m))

(cl:ensure-generic-function 'yaws-val :lambda-list '(m))
(cl:defmethod yaws-val ((m <generatePath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader uav_motion-srv:yaws-val is deprecated.  Use uav_motion-srv:yaws instead.")
  (yaws m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <generatePath-request>) ostream)
  "Serializes a message object of type '<generatePath-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'positions))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'positions))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'yaws))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'yaws))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <generatePath-request>) istream)
  "Deserializes a message object of type '<generatePath-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'positions) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'positions)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Point))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'yaws) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'yaws)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<generatePath-request>)))
  "Returns string type for a service object of type '<generatePath-request>"
  "uav_motion/generatePathRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'generatePath-request)))
  "Returns string type for a service object of type 'generatePath-request"
  "uav_motion/generatePathRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<generatePath-request>)))
  "Returns md5sum for a message object of type '<generatePath-request>"
  "1e9402e475555a31183152ff3274dfb1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'generatePath-request)))
  "Returns md5sum for a message object of type 'generatePath-request"
  "1e9402e475555a31183152ff3274dfb1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<generatePath-request>)))
  "Returns full string definition for message of type '<generatePath-request>"
  (cl:format cl:nil "geometry_msgs/Point[] positions~%float32[] yaws~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'generatePath-request)))
  "Returns full string definition for message of type 'generatePath-request"
  (cl:format cl:nil "geometry_msgs/Point[] positions~%float32[] yaws~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <generatePath-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'positions) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'yaws) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <generatePath-request>))
  "Converts a ROS message object to a list"
  (cl:list 'generatePath-request
    (cl:cons ':positions (positions msg))
    (cl:cons ':yaws (yaws msg))
))
;//! \htmlinclude generatePath-response.msg.html

(cl:defclass <generatePath-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass generatePath-response (<generatePath-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <generatePath-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'generatePath-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name uav_motion-srv:<generatePath-response> is deprecated: use uav_motion-srv:generatePath-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <generatePath-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader uav_motion-srv:success-val is deprecated.  Use uav_motion-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <generatePath-response>) ostream)
  "Serializes a message object of type '<generatePath-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <generatePath-response>) istream)
  "Deserializes a message object of type '<generatePath-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<generatePath-response>)))
  "Returns string type for a service object of type '<generatePath-response>"
  "uav_motion/generatePathResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'generatePath-response)))
  "Returns string type for a service object of type 'generatePath-response"
  "uav_motion/generatePathResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<generatePath-response>)))
  "Returns md5sum for a message object of type '<generatePath-response>"
  "1e9402e475555a31183152ff3274dfb1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'generatePath-response)))
  "Returns md5sum for a message object of type 'generatePath-response"
  "1e9402e475555a31183152ff3274dfb1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<generatePath-response>)))
  "Returns full string definition for message of type '<generatePath-response>"
  (cl:format cl:nil "bool success~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'generatePath-response)))
  "Returns full string definition for message of type 'generatePath-response"
  (cl:format cl:nil "bool success~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <generatePath-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <generatePath-response>))
  "Converts a ROS message object to a list"
  (cl:list 'generatePath-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'generatePath)))
  'generatePath-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'generatePath)))
  'generatePath-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'generatePath)))
  "Returns string type for a service object of type '<generatePath>"
  "uav_motion/generatePath")