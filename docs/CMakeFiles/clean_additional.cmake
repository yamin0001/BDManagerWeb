# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Release")
  file(REMOVE_RECURSE
  "CMakeFiles/appBDManagerWeb_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appBDManagerWeb_autogen.dir/ParseCache.txt"
  "appBDManagerWeb_autogen"
  )
endif()
