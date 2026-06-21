# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src"
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build"
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix"
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/tmp"
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp"
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src"
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp${cfgdir}") # cfgdir has leading slash
endif()
