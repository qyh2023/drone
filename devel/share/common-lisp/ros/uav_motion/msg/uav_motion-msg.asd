
(cl:in-package :asdf)

(defsystem "uav_motion-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :actionlib_msgs-msg
               :geometry_msgs-msg
               :std_msgs-msg
)
  :components ((:file "_package")
    (:file "waypointsAction" :depends-on ("_package_waypointsAction"))
    (:file "_package_waypointsAction" :depends-on ("_package"))
    (:file "waypointsActionFeedback" :depends-on ("_package_waypointsActionFeedback"))
    (:file "_package_waypointsActionFeedback" :depends-on ("_package"))
    (:file "waypointsActionGoal" :depends-on ("_package_waypointsActionGoal"))
    (:file "_package_waypointsActionGoal" :depends-on ("_package"))
    (:file "waypointsActionResult" :depends-on ("_package_waypointsActionResult"))
    (:file "_package_waypointsActionResult" :depends-on ("_package"))
    (:file "waypointsFeedback" :depends-on ("_package_waypointsFeedback"))
    (:file "_package_waypointsFeedback" :depends-on ("_package"))
    (:file "waypointsGoal" :depends-on ("_package_waypointsGoal"))
    (:file "_package_waypointsGoal" :depends-on ("_package"))
    (:file "waypointsResult" :depends-on ("_package_waypointsResult"))
    (:file "_package_waypointsResult" :depends-on ("_package"))
  ))