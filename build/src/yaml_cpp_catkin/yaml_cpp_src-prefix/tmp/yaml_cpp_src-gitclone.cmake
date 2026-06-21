# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

if(EXISTS "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitclone-lastrun.txt" AND EXISTS "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitinfo.txt" AND
  "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitclone-lastrun.txt" IS_NEWER_THAN "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitinfo.txt")
  message(STATUS
    "Avoiding repeated git clone, stamp file is up to date: "
    "'/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitclone-lastrun.txt'"
  )
  return()
endif()

execute_process(
  COMMAND ${CMAKE_COMMAND} -E rm -rf "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to remove directory: '/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src'")
endif()

# try the clone 3 times in case there is an odd git clone issue
set(error_code 1)
set(number_of_tries 0)
while(error_code AND number_of_tries LESS 3)
  execute_process(
    COMMAND "/usr/bin/git"
            clone --no-checkout --config "advice.detachedHead=false" "https://github.com/jbeder/yaml-cpp" "yaml_cpp_src"
    WORKING_DIRECTORY "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src"
    RESULT_VARIABLE error_code
  )
  math(EXPR number_of_tries "${number_of_tries} + 1")
endwhile()
if(number_of_tries GREATER 1)
  message(STATUS "Had to git clone more than once: ${number_of_tries} times.")
endif()
if(error_code)
  message(FATAL_ERROR "Failed to clone repository: 'https://github.com/jbeder/yaml-cpp'")
endif()

execute_process(
  COMMAND "/usr/bin/git"
          checkout "11607eb5bf1258641d80f7051e7cf09e317b4746" --
  WORKING_DIRECTORY "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to checkout tag: '11607eb5bf1258641d80f7051e7cf09e317b4746'")
endif()

set(init_submodules TRUE)
if(init_submodules)
  execute_process(
    COMMAND "/usr/bin/git" 
            submodule update --recursive --init 
    WORKING_DIRECTORY "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src"
    RESULT_VARIABLE error_code
  )
endif()
if(error_code)
  message(FATAL_ERROR "Failed to update submodules in: '/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src'")
endif()

# Complete success, update the script-last-run stamp file:
#
execute_process(
  COMMAND ${CMAKE_COMMAND} -E copy "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitinfo.txt" "/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitclone-lastrun.txt"
  RESULT_VARIABLE error_code
)
if(error_code)
  message(FATAL_ERROR "Failed to copy script-last-run stamp file: '/home/ubuntu/docking_ws/build/src/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-stamp/yaml_cpp_src-gitclone-lastrun.txt'")
endif()
