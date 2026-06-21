;; Auto-generated. Do not edit!


(when (boundp 'uav_motion::release)
  (if (not (find-package "UAV_MOTION"))
    (make-package "UAV_MOTION"))
  (shadow 'release (find-package "UAV_MOTION")))
(unless (find-package "UAV_MOTION::RELEASE")
  (make-package "UAV_MOTION::RELEASE"))
(unless (find-package "UAV_MOTION::RELEASEREQUEST")
  (make-package "UAV_MOTION::RELEASEREQUEST"))
(unless (find-package "UAV_MOTION::RELEASERESPONSE")
  (make-package "UAV_MOTION::RELEASERESPONSE"))

(in-package "ROS")





(defclass uav_motion::releaseRequest
  :super ros::object
  :slots (_request ))

(defmethod uav_motion::releaseRequest
  (:init
   (&key
    ((:request __request) nil)
    )
   (send-super :init)
   (setq _request __request)
   self)
  (:request
   (&optional (__request :null))
   (if (not (eq __request :null)) (setq _request __request)) _request)
  (:serialization-length
   ()
   (+
    ;; bool _request
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _request
       (if _request (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _request
     (setq _request (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass uav_motion::releaseResponse
  :super ros::object
  :slots (_success ))

(defmethod uav_motion::releaseResponse
  (:init
   (&key
    ((:success __success) nil)
    )
   (send-super :init)
   (setq _success __success)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass uav_motion::release
  :super ros::object
  :slots ())

(setf (get uav_motion::release :md5sum-) "73febd61b8e953d7433f73e2e36e8177")
(setf (get uav_motion::release :datatype-) "uav_motion/release")
(setf (get uav_motion::release :request) uav_motion::releaseRequest)
(setf (get uav_motion::release :response) uav_motion::releaseResponse)

(defmethod uav_motion::releaseRequest
  (:response () (instance uav_motion::releaseResponse :init)))

(setf (get uav_motion::releaseRequest :md5sum-) "73febd61b8e953d7433f73e2e36e8177")
(setf (get uav_motion::releaseRequest :datatype-) "uav_motion/releaseRequest")
(setf (get uav_motion::releaseRequest :definition-)
      "# Release.srv

bool request
---
bool success

")

(setf (get uav_motion::releaseResponse :md5sum-) "73febd61b8e953d7433f73e2e36e8177")
(setf (get uav_motion::releaseResponse :datatype-) "uav_motion/releaseResponse")
(setf (get uav_motion::releaseResponse :definition-)
      "# Release.srv

bool request
---
bool success

")



(provide :uav_motion/release "73febd61b8e953d7433f73e2e36e8177")


