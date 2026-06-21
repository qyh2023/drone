# Install script for directory: /home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  foreach(file
      "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5.3"
      "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5"
      )
    if(EXISTS "${file}" AND
       NOT IS_SYMLINK "${file}")
      file(RPATH_CHECK
           FILE "${file}"
           RPATH "")
    endif()
  endforeach()
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5.3;/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib" TYPE SHARED_LIBRARY FILES
    "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/libyaml-cpp0.5.so.0.5.3"
    "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/libyaml-cpp0.5.so.0.5"
    )
  foreach(file
      "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5.3"
      "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5"
      )
    if(EXISTS "${file}" AND
       NOT IS_SYMLINK "${file}")
      if(CMAKE_INSTALL_DO_STRIP)
        execute_process(COMMAND "/usr/bin/strip" "${file}")
      endif()
    endif()
  endforeach()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib" TYPE SHARED_LIBRARY FILES "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/libyaml-cpp0.5.so")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/include/yaml-cpp/")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/include/yaml-cpp" TYPE DIRECTORY FILES "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src/include/yaml-cpp/" FILES_MATCHING REGEX "/[^/]*\\.h$")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "dev" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-config.cmake;/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-config-version.cmake")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp" TYPE FILE FILES
    "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/CMakeFiles/yaml-cpp0.5-config.cmake"
    "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/yaml-cpp0.5-config-version.cmake"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-targets.cmake")
    file(DIFFERENT _cmake_export_file_changed FILES
         "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-targets.cmake"
         "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/CMakeFiles/Export/ae5d0fdee1d45245c3f3628074bb214c/yaml-cpp0.5-targets.cmake")
    if(_cmake_export_file_changed)
      file(GLOB _cmake_old_config_files "$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-targets-*.cmake")
      if(_cmake_old_config_files)
        string(REPLACE ";" ", " _cmake_old_config_files_text "${_cmake_old_config_files}")
        message(STATUS "Old export file \"$ENV{DESTDIR}/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-targets.cmake\" will be replaced.  Removing files [${_cmake_old_config_files_text}].")
        unset(_cmake_old_config_files_text)
        file(REMOVE ${_cmake_old_config_files})
      endif()
      unset(_cmake_old_config_files)
    endif()
    unset(_cmake_export_file_changed)
  endif()
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-targets.cmake")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp" TYPE FILE FILES "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/CMakeFiles/Export/ae5d0fdee1d45245c3f3628074bb214c/yaml-cpp0.5-targets.cmake")
  if(CMAKE_INSTALL_CONFIG_NAME MATCHES "^([Rr][Ee][Ll][Ee][Aa][Ss][Ee])$")
    list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
     "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp/yaml-cpp0.5-targets-release.cmake")
    if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
      message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
    endif()
    if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
      message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
    endif()
    file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/cmake/yaml-cpp" TYPE FILE FILES "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/CMakeFiles/Export/ae5d0fdee1d45245c3f3628074bb214c/yaml-cpp0.5-targets-release.cmake")
  endif()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/pkgconfig/yaml-cpp0.5.pc")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/pkgconfig" TYPE FILE FILES "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/yaml-cpp0.5.pc")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for each subdirectory.
  include("/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/test/cmake_install.cmake")
  include("/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/util/cmake_install.cmake")

endif()

if(CMAKE_INSTALL_COMPONENT)
  set(CMAKE_INSTALL_MANIFEST "install_manifest_${CMAKE_INSTALL_COMPONENT}.txt")
else()
  set(CMAKE_INSTALL_MANIFEST "install_manifest.txt")
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
file(WRITE "/home/ubuntu/docking_ws/build/yaml_cpp_catkin/yaml_cpp_src-prefix/src/yaml_cpp_src-build/${CMAKE_INSTALL_MANIFEST}"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
