add_executable(lifter
  main.cpp
)

add_library(skibasm_lib INTERFACE)
target_include_directories(skibasm_lib
  INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}
)

target_include_directories(lifter
  PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}
)
