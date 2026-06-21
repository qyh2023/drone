cmake_minimum_required(VERSION 3.0.2)
project(joint_controller)

add_compile_options(-std=c++11)

find_package(catkin REQUIRED COMPONENTS
  roscpp
  rospy
  std_msgs
  dynamixel_workbench_toolbox
)

catkin_package(
  INCLUDE_DIRS include
  CATKIN_DEPENDS roscpp rospy dynamixel_workbench_toolbox
  LIBRARIES dynamixel_sdk
)

###########
## Build ##
###########

## Specify additional locations of header files
## Your package locations should be listed before other locations
include_directories(
# include
  ../include
  ${catkin_INCLUDE_DIRS}
)
include_directories("/usr/include/eigen3")


#add_dependencies(dynamixel_sdk ${${PROJECT_NAME}_EXPORTED_TARGETS} ${catkin_EXPORTED_TARGETS})
#target_link_libraries(dynamixel_sdk ${catkin_LIBRARIES})


#############
## Testing ##
#############

add_executable(joint_position_control src/joint_position_control.cpp)  
target_link_libraries(joint_position_control ${catkin_LIBRARIES})

add_executable(impedance_control src/impedance_control.cpp)  
target_link_libraries(impedance_control ${catkin_LIBRARIES})

#add_executable(reboot src/reboot.cpp)  
#target_link_libraries(reboot ${catkin_LIBRARIES} joint_controller)

add_executable(publish_joint_angle src/publish_joint_angle.cpp)  
target_link_libraries(publish_joint_angle ${catkin_LIBRARIES})
