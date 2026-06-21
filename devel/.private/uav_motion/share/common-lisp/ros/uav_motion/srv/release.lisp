; Auto-generated. Do not edit!


(cl:in-package uav_motion-srv)


;//! \htmlinclude release-request.msg.html

(cl:defclass <release-request> (roslisp-msg-protocol:ros-message)
  ((request
    :reader request
    :initarg :request
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass release-request (<release-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <release-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'release-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name uav_motion-srv:<release-request> is deprecated: use uav_motion-srv:release-request instead.")))

(cl:ensure-generic-function 'request-val :lambda-list '(m))
(cl:defmethod request-val ((m <release-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader uav_motion-srv:request-val is deprecated.  Use uav_motion-srv:request instead.")
  (request m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <release-request>) ostream)
  "Serializes a message object of type '<release-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'request) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <release-request>) istream)
  "Deserializes a message object of type '<release-request>"
    (cl:setf (cl:slot-value msg 'request) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<release-request>)))
  "Returns string type for a service object of type '<release-request>"
  "uav_motion/releaseRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'release-request)))
  "Returns string type for a service object of type 'release-request"
  "uav_motion/releaseRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<release-request>)))
  "Returns md5sum for a message object of type '<release-request>"
  "73febd61b8e953d7433f73e2e36e8177")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'release-request)))
  "Returns md5sum for a message object of type 'release-request"
  "73febd61b8e953d7433f73e2e36e8177")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<release-request>)))
  "Returns full string definition for message of type '<release-request>"
  (cl:format cl:nil "# Release.srv~%~%bool request~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'release-request)))
  "Returns full string definition for message of type 'release-request"
  (cl:format cl:nil "# Release.srv~%~%bool request~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <release-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <release-request>))
  "Converts a ROS message object to a list"
  (cl:list 'release-request
    (cl:cons ':request (request msg))
))
;//! \htmlinclude release-response.msg.html

(cl:defclass <release-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass release-response (<release-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <release-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'release-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name uav_motion-srv:<release-response> is deprecated: use uav_motion-srv:release-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <release-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader uav_motion-srv:success-val is deprecated.  Use uav_motion-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <release-response>) ostream)
  "Serializes a message object of type '<release-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <release-response>) istream)
  "Deserializes a message object of type '<release-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<release-response>)))
  "Returns string type for a service object of type '<release-response>"
  "uav_motion/releaseResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'release-response)))
  "Returns string type for a service object of type 'release-response"
  "uav_motion/releaseResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<release-response>)))
  "Returns md5sum for a message object of type '<release-response>"
  "73febd61b8e953d7433f73e2e36e8177")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'release-response)))
  "Returns md5sum for a message object of type 'release-response"
  "73febd61b8e953d7433f73e2e36e8177")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<release-response>)))
  "Returns full string definition for message of type '<release-response>"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'release-response)))
  "Returns full string definition for message of type 'release-response"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <release-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <release-response>))
  "Converts a ROS message object to a list"
  (cl:list 'release-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'release)))
  'release-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'release)))
  'release-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'release)))
  "Returns string type for a service object of type '<release>"
  "uav_motion/release")