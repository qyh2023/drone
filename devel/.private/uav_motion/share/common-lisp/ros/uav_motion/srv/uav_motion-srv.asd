
(cl:in-package :asdf)

(defsystem "uav_motion-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
)
  :components ((:file "_package")
    (:file "generatePath" :depends-on ("_package_generatePath"))
    (:file "_package_generatePath" :depends-on ("_package"))
    (:file "release" :depends-on ("_package_release"))
    (:file "_package_release" :depends-on ("_package"))
  ))