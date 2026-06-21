;; Auto-generated. Do not edit!


(when (boundp 'uav_motion::generatePath)
  (if (not (find-package "UAV_MOTION"))
    (make-package "UAV_MOTION"))
  (shadow 'generatePath (find-package "UAV_MOTION")))
(unless (find-package "UAV_MOTION::GENERATEPATH")
  (make-package "UAV_MOTION::GENERATEPATH"))
(unless (find-package "UAV_MOTION::GENERATEPATHREQUEST")
  (make-package "UAV_MOTION::GENERATEPATHREQUEST"))
(unless (find-package "UAV_MOTION::GENERATEPATHRESPONSE")
  (make-package "UAV_MOTION::GENERATEPATHRESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass uav_motion::generatePathRequest
  :super ros::object
  :slots (_positions _yaws ))

(defmethod uav_motion::generatePathRequest
  (:init
   (&key
    ((:positions __positions) ())
    ((:yaws __yaws) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _positions __positions)
   (setq _yaws __yaws)
   self)
  (:positions
   (&rest __positions)
   (if (keywordp (car __positions))
       (send* _positions __positions)
     (progn
       (if __positions (setq _positions (car __positions)))
       _positions)))
  (:yaws
   (&optional __yaws)
   (if __yaws (setq _yaws __yaws)) _yaws)
  (:serialization-length
   ()
   (+
    ;; geometry_msgs/Point[] _positions
    (apply #'+ (send-all _positions :serialization-length)) 4
    ;; float32[] _yaws
    (* 4    (length _yaws)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; geometry_msgs/Point[] _positions
     (write-long (length _positions) s)
     (dolist (elem _positions)
       (send elem :serialize s)
       )
     ;; float32[] _yaws
     (write-long (length _yaws) s)
     (dotimes (i (length _yaws))
       (sys::poke (elt _yaws i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; geometry_msgs/Point[] _positions
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _positions (let (r) (dotimes (i n) (push (instance geometry_msgs::Point :init) r)) r))
     (dolist (elem- _positions)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; float32[] _yaws
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _yaws (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _yaws i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(defclass uav_motion::generatePathResponse
  :super ros::object
  :slots (_success ))

(defmethod uav_motion::generatePathResponse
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

(defclass uav_motion::generatePath
  :super ros::object
  :slots ())

(setf (get uav_motion::generatePath :md5sum-) "1e9402e475555a31183152ff3274dfb1")
(setf (get uav_motion::generatePath :datatype-) "uav_motion/generatePath")
(setf (get uav_motion::generatePath :request) uav_motion::generatePathRequest)
(setf (get uav_motion::generatePath :response) uav_motion::generatePathResponse)

(defmethod uav_motion::generatePathRequest
  (:response () (instance uav_motion::generatePathResponse :init)))

(setf (get uav_motion::generatePathRequest :md5sum-) "1e9402e475555a31183152ff3274dfb1")
(setf (get uav_motion::generatePathRequest :datatype-) "uav_motion/generatePathRequest")
(setf (get uav_motion::generatePathRequest :definition-)
      "geometry_msgs/Point[] positions
float32[] yaws

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool success
")

(setf (get uav_motion::generatePathResponse :md5sum-) "1e9402e475555a31183152ff3274dfb1")
(setf (get uav_motion::generatePathResponse :datatype-) "uav_motion/generatePathResponse")
(setf (get uav_motion::generatePathResponse :definition-)
      "geometry_msgs/Point[] positions
float32[] yaws

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
---
bool success
")



(provide :uav_motion/generatePath "1e9402e475555a31183152ff3274dfb1")


