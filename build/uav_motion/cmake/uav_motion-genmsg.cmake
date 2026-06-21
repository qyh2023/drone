# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "uav_motion: 7 messages, 4 services")

set(MSG_I_FLAGS "-Iuav_motion:/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg;-Idynamic_reconfigure:/opt/ros/noetic/share/dynamic_reconfigure/cmake/../msg;-Iroscpp:/opt/ros/noetic/share/roscpp/cmake/../msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg;-Isensor_msgs:/opt/ros/noetic/share/sensor_msgs/cmake/../msg;-Inav_msgs:/opt/ros/noetic/share/nav_msgs/cmake/../msg;-Igeometry_msgs:/opt/ros/noetic/share/geometry_msgs/cmake/../msg;-Icontroller_msgs:/home/ubuntu/docking_ws/src/mavros_controllers/controller_msgs/msg;-Itf:/opt/ros/noetic/share/tf/cmake/../msg;-Imavros_msgs:/opt/ros/noetic/share/mavros_msgs/cmake/../msg;-Iactionlib:/opt/ros/noetic/share/actionlib/cmake/../msg;-Imav_msgs:/home/ubuntu/docking_ws/src/mav_comm/mav_msgs/msg;-Imav_planning_msgs:/home/ubuntu/docking_ws/src/mav_comm/mav_planning_msgs/msg;-Iactionlib_msgs:/opt/ros/noetic/share/actionlib_msgs/cmake/../msg;-Igeographic_msgs:/opt/ros/noetic/share/geographic_msgs/cmake/../msg;-Itrajectory_msgs:/opt/ros/noetic/share/trajectory_msgs/cmake/../msg;-Iuuid_msgs:/opt/ros/noetic/share/uuid_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(uav_motion_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" "uav_motion/waypointsActionGoal:uav_motion/waypointsResult:std_msgs/Header:uav_motion/waypointsActionResult:uav_motion/waypointsFeedback:actionlib_msgs/GoalID:geometry_msgs/Point:uav_motion/waypointsActionFeedback:actionlib_msgs/GoalStatus:uav_motion/waypointsGoal"
)

get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" "std_msgs/Header:uav_motion/waypointsGoal:actionlib_msgs/GoalID:geometry_msgs/Point"
)

get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" "uav_motion/waypointsResult:std_msgs/Header:actionlib_msgs/GoalStatus:actionlib_msgs/GoalID"
)

get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" "uav_motion/waypointsFeedback:std_msgs/Header:actionlib_msgs/GoalStatus:actionlib_msgs/GoalID"
)

get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" "std_msgs/Header:geometry_msgs/Point"
)

get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" ""
)

get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" ""
)

get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" ""
)

get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" NAME_WE)
add_custom_target(_uav_motion_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "uav_motion" "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" "geometry_msgs/Point"
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_msg_cpp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)

### Generating Services
_generate_srv_cpp(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)
_generate_srv_cpp(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
)

### Generating Module File
_generate_module_cpp(uav_motion
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(uav_motion_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(uav_motion_generate_messages uav_motion_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_cpp _uav_motion_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(uav_motion_gencpp)
add_dependencies(uav_motion_gencpp uav_motion_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS uav_motion_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_msg_eus(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)

### Generating Services
_generate_srv_eus(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)
_generate_srv_eus(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
)

### Generating Module File
_generate_module_eus(uav_motion
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(uav_motion_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(uav_motion_generate_messages uav_motion_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_eus _uav_motion_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(uav_motion_geneus)
add_dependencies(uav_motion_geneus uav_motion_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS uav_motion_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_msg_lisp(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)

### Generating Services
_generate_srv_lisp(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)
_generate_srv_lisp(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
)

### Generating Module File
_generate_module_lisp(uav_motion
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(uav_motion_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(uav_motion_generate_messages uav_motion_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_lisp _uav_motion_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(uav_motion_genlisp)
add_dependencies(uav_motion_genlisp uav_motion_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS uav_motion_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_msg_nodejs(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)

### Generating Services
_generate_srv_nodejs(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)
_generate_srv_nodejs(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
)

### Generating Module File
_generate_module_nodejs(uav_motion
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(uav_motion_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(uav_motion_generate_messages uav_motion_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_nodejs _uav_motion_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(uav_motion_gennodejs)
add_dependencies(uav_motion_gennodejs uav_motion_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS uav_motion_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg"
  "${MSG_I_FLAGS}"
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalStatus.msg;/opt/ros/noetic/share/actionlib_msgs/cmake/../msg/GoalID.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_msg_py(uav_motion
  "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)

### Generating Services
_generate_srv_py(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)
_generate_srv_py(uav_motion
  "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
)

### Generating Module File
_generate_module_py(uav_motion
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(uav_motion_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(uav_motion_generate_messages uav_motion_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsAction.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsActionFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsGoal.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsResult.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/devel/.private/uav_motion/share/uav_motion/msg/waypointsFeedback.msg" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/release.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/ubuntu/docking_ws/src/uav_motion/srv/generatePath.srv" NAME_WE)
add_dependencies(uav_motion_generate_messages_py _uav_motion_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(uav_motion_genpy)
add_dependencies(uav_motion_genpy uav_motion_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS uav_motion_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/uav_motion
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET dynamic_reconfigure_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp dynamic_reconfigure_generate_messages_cpp)
endif()
if(TARGET roscpp_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp roscpp_generate_messages_cpp)
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()
if(TARGET sensor_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp sensor_msgs_generate_messages_cpp)
endif()
if(TARGET nav_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp nav_msgs_generate_messages_cpp)
endif()
if(TARGET geometry_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp geometry_msgs_generate_messages_cpp)
endif()
if(TARGET controller_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp controller_msgs_generate_messages_cpp)
endif()
if(TARGET tf_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp tf_generate_messages_cpp)
endif()
if(TARGET mavros_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp mavros_msgs_generate_messages_cpp)
endif()
if(TARGET actionlib_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp actionlib_generate_messages_cpp)
endif()
if(TARGET mav_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp mav_msgs_generate_messages_cpp)
endif()
if(TARGET mav_planning_msgs_generate_messages_cpp)
  add_dependencies(uav_motion_generate_messages_cpp mav_planning_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/uav_motion
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET dynamic_reconfigure_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus dynamic_reconfigure_generate_messages_eus)
endif()
if(TARGET roscpp_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus roscpp_generate_messages_eus)
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus std_msgs_generate_messages_eus)
endif()
if(TARGET sensor_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus sensor_msgs_generate_messages_eus)
endif()
if(TARGET nav_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus nav_msgs_generate_messages_eus)
endif()
if(TARGET geometry_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus geometry_msgs_generate_messages_eus)
endif()
if(TARGET controller_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus controller_msgs_generate_messages_eus)
endif()
if(TARGET tf_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus tf_generate_messages_eus)
endif()
if(TARGET mavros_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus mavros_msgs_generate_messages_eus)
endif()
if(TARGET actionlib_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus actionlib_generate_messages_eus)
endif()
if(TARGET mav_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus mav_msgs_generate_messages_eus)
endif()
if(TARGET mav_planning_msgs_generate_messages_eus)
  add_dependencies(uav_motion_generate_messages_eus mav_planning_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/uav_motion
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET dynamic_reconfigure_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp dynamic_reconfigure_generate_messages_lisp)
endif()
if(TARGET roscpp_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp roscpp_generate_messages_lisp)
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()
if(TARGET sensor_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp sensor_msgs_generate_messages_lisp)
endif()
if(TARGET nav_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp nav_msgs_generate_messages_lisp)
endif()
if(TARGET geometry_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp geometry_msgs_generate_messages_lisp)
endif()
if(TARGET controller_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp controller_msgs_generate_messages_lisp)
endif()
if(TARGET tf_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp tf_generate_messages_lisp)
endif()
if(TARGET mavros_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp mavros_msgs_generate_messages_lisp)
endif()
if(TARGET actionlib_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp actionlib_generate_messages_lisp)
endif()
if(TARGET mav_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp mav_msgs_generate_messages_lisp)
endif()
if(TARGET mav_planning_msgs_generate_messages_lisp)
  add_dependencies(uav_motion_generate_messages_lisp mav_planning_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/uav_motion
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET dynamic_reconfigure_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs dynamic_reconfigure_generate_messages_nodejs)
endif()
if(TARGET roscpp_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs roscpp_generate_messages_nodejs)
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()
if(TARGET sensor_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs sensor_msgs_generate_messages_nodejs)
endif()
if(TARGET nav_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs nav_msgs_generate_messages_nodejs)
endif()
if(TARGET geometry_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs geometry_msgs_generate_messages_nodejs)
endif()
if(TARGET controller_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs controller_msgs_generate_messages_nodejs)
endif()
if(TARGET tf_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs tf_generate_messages_nodejs)
endif()
if(TARGET mavros_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs mavros_msgs_generate_messages_nodejs)
endif()
if(TARGET actionlib_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs actionlib_generate_messages_nodejs)
endif()
if(TARGET mav_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs mav_msgs_generate_messages_nodejs)
endif()
if(TARGET mav_planning_msgs_generate_messages_nodejs)
  add_dependencies(uav_motion_generate_messages_nodejs mav_planning_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/uav_motion
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET dynamic_reconfigure_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py dynamic_reconfigure_generate_messages_py)
endif()
if(TARGET roscpp_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py roscpp_generate_messages_py)
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py std_msgs_generate_messages_py)
endif()
if(TARGET sensor_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py sensor_msgs_generate_messages_py)
endif()
if(TARGET nav_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py nav_msgs_generate_messages_py)
endif()
if(TARGET geometry_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py geometry_msgs_generate_messages_py)
endif()
if(TARGET controller_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py controller_msgs_generate_messages_py)
endif()
if(TARGET tf_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py tf_generate_messages_py)
endif()
if(TARGET mavros_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py mavros_msgs_generate_messages_py)
endif()
if(TARGET actionlib_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py actionlib_generate_messages_py)
endif()
if(TARGET mav_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py mav_msgs_generate_messages_py)
endif()
if(TARGET mav_planning_msgs_generate_messages_py)
  add_dependencies(uav_motion_generate_messages_py mav_planning_msgs_generate_messages_py)
endif()
