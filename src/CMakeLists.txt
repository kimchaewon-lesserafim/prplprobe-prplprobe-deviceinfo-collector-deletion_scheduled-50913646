find_package(Protobuf CONFIG)
if (NOT Protobuf_FOUND)
  find_package(Protobuf REQUIRED)
endif()

set(AMX_LDFLAGS
    amxb
    amxc
    amxrt
    )

set(SOURCES
    deviceinfo.cc
    )

source_group(TREE ${CMAKE_CURRENT_SOURCE_DIR} FILES ${SOURCES})

# For test target we need to link deviceinfo-module objects extect main function because it would be run.
# To avoid that undesired behaviour, we create an object lib (deviceinfo_obj) which is linked with both deviceinfo-module and test_deviceinfo-module executables.
# deviceinfo-module will add main.cc in addition to SOURCES files to add main function.
add_library(deviceinfo_obj OBJECT ${SOURCES})
target_include_directories(deviceinfo_obj PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/../include)
target_link_libraries(deviceinfo_obj PUBLIC protobuf::libprotobuf prplprobe sahtrace ${AMX_LDFLAGS})
