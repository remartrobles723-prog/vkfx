add_subdirectory(shader)
add_subdirectory(reshade)

set(VK_BASALT_SRC
    basalt.cpp
    buffer.cpp
    command_buffer.cpp
    config.cpp
    descriptor_set.cpp
    effect_cas.cpp
    effect.cpp
    effect_deband.cpp
    effect_dls.cpp
    effect_fxaa.cpp
    effect_lut.cpp
    effect_reshade.cpp
    effect_simple.cpp
    effect_smaa.cpp
    effect_transfer.cpp
    fake_swapchain.cpp
    format.cpp
    framebuffer.cpp
    graphics_pipeline.cpp
    image.cpp
    image_view.cpp
    keyboard_input.cpp
    logger.cpp
    logical_swapchain.cpp
    lut_cube.cpp
    memory.cpp
    renderpass.cpp
    reshade_uniforms.cpp
    sampler.cpp
    shader.cpp
    stb_image.c
    stb_image_resize.c
    util.cpp
    vkdispatch.cpp
)

include(GNUInstallDirs)

configure_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/config_paths.hpp.in"
    "${CMAKE_CURRENT_BINARY_DIR}/config_paths.hpp"
)

add_library(keyboard_input_x11 STATIC keyboard_input_x11.cpp)

set_property(TARGET keyboard_input_x11 PROPERTY POSITION_INDEPENDENT_CODE ON)

add_library(vkbasalt SHARED ${VK_BASALT_SRC})

add_dependencies(vkbasalt shaders)

target_include_directories(vkbasalt PUBLIC
    ${CMAKE_CURRENT_BINARY_DIR}
    ${CMAKE_BINARY_DIR}/src/shader
)
target_include_directories(vkbasalt PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

target_link_libraries(vkbasalt
    PRIVATE
    keyboard_input_x11
    reshade
    X11::X11
)

set_target_properties(vkbasalt PROPERTIES
    GNU_SYMBOL_VISIBILITY "hidden"
)

install(TARGETS vkbasalt
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
)
