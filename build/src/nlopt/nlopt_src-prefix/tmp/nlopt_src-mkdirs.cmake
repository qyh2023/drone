# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src/nlopt_src"
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src/nlopt_src-build"
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix"
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/tmp"
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src/nlopt_src-stamp"
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src"
  "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src/nlopt_src-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src/nlopt_src-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/ubuntu/docking_ws/build/src/nlopt/nlopt_src-prefix/src/nlopt_src-stamp${cfgdir}") # cfgdir has leading slash
endif()
