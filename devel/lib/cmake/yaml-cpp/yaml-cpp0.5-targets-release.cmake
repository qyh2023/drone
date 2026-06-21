#----------------------------------------------------------------
# Generated CMake target import file for configuration "Release".
#----------------------------------------------------------------

# Commands may need to know the format version.
set(CMAKE_IMPORT_FILE_VERSION 1)

# Import target "yaml-cpp0.5" for configuration "Release"
set_property(TARGET yaml-cpp0.5 APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
set_target_properties(yaml-cpp0.5 PROPERTIES
  IMPORTED_LOCATION_RELEASE "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5.3"
  IMPORTED_SONAME_RELEASE "libyaml-cpp0.5.so.0.5"
  )

list(APPEND _cmake_import_check_targets yaml-cpp0.5 )
list(APPEND _cmake_import_check_files_for_yaml-cpp0.5 "/home/ubuntu/docking_ws/devel/.private/yaml_cpp_catkin/lib/libyaml-cpp0.5.so.0.5.3" )

# Commands beyond this point should not need to know the version.
set(CMAKE_IMPORT_FILE_VERSION)
